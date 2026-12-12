#!/bin/bash
set -e
cd ~/workspace/android-build
export JAVA_HOME=$PWD/tools/jdk-17.0.21.1+2
export PATH=$JAVA_HOME/bin:$PATH
BT=$PWD/tools/sdk/build-tools/android-14
AJAR=$PWD/tools/sdk/platforms/android-34/android.jar
rm -rf build && mkdir -p build/compiled build/classes build/dex
$BT/aapt2 compile --dir app/res -o build/compiled/res.zip
$BT/aapt2 link -o build/unsigned.apk -I $AJAR --manifest app/AndroidManifest.xml -A app/assets build/compiled/res.zip
javac -encoding UTF-8 -source 17 -target 17 -cp $AJAR -d build/classes app/src/com/ahmef/bookscanner/MainActivity.java
$BT/d8 --lib $AJAR --output build/dex build/classes/com/ahmef/bookscanner/*.class
cd build/dex && zip -q ../unsigned.apk classes.dex && cd ../..
$BT/zipalign -f 4 build/unsigned.apk build/aligned.apk
if [ ! -f release.keystore ]; then
  keytool -genkeypair -keystore release.keystore -alias bookscanner -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass bookscanner123 -keypass bookscanner123 -dname "CN=Book Scanner, O=Ahmef, C=MA" > /dev/null 2>&1
fi
mkdir -p ~/workspace/your_files/book-scanner-app
$BT/apksigner sign --ks release.keystore --ks-pass pass:bookscanner123 --key-pass pass:bookscanner123 \
  --out ~/workspace/your_files/book-scanner-app/book-scanner.apk build/aligned.apk
$BT/apksigner verify --print-certs ~/workspace/your_files/book-scanner-app/book-scanner.apk | head -3
$BT/aapt2 dump badging ~/workspace/your_files/book-scanner-app/book-scanner.apk | head -5
ls -lh ~/workspace/your_files/book-scanner-app/book-scanner.apk
