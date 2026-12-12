# ماسح الكتب الذكي — كود أندرويد

- `app/src/com/ahmef/bookscanner/MainActivity.java` — غلاف WebView أندرويد:
  كاميرا/معرض، وجسر AndroidBridge لحفظ الملفات في التنزيلات.
- `app/assets/index.html` — التطبيق نفسه (واجهة ومنطق المسح كاملاً).
- `app/AndroidManifest.xml` — الاسم والأيقونة والأذونات.
- `build.sh` — سكربت البناء والتوقيع (يحتاج JDK 17 وأدوات Android SDK:
  aapt2 وd8 وzipalign وapksigner، ويتوقعها في مجلد tools/ بجانبه).

لتعديل التطبيق عدّل `app/assets/index.html` ثم أعد البناء.
ملاحظة: مفتاح التوقيع غير مرفق؛ أنشئ مفتاحك الخاص واحتفظ به سراً،
لأن تحديثات التطبيق يجب أن تُوقَّع بالمفتاح نفسه.

الأيقونة: ولّدها بـ `python3 make_icon.py app/res/mipmap-xxxhdpi/ic_launcher.png` (تحتاج Pillow).
