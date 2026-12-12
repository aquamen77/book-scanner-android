"""Generate the app icon (512x512 PNG). Usage: python3 make_icon.py OUTPUT_PATH"""
import sys
from PIL import Image, ImageDraw
img = Image.new('RGB', (512, 512), (8, 42, 102))
d = ImageDraw.Draw(img)
d.rounded_rectangle([16, 16, 496, 496], radius=90, outline=(0, 212, 255), width=14)
d.polygon([(256, 150), (120, 105), (120, 390), (256, 435)], fill=(255, 255, 255))
d.polygon([(256, 150), (392, 105), (392, 390), (256, 435)], fill=(190, 225, 255))
d.line([256, 150, 256, 435], fill=(8, 42, 102), width=12)
for i in range(4):
    y = 185 + i * 52
    d.line([150, y, 228, y + 22], fill=(120, 160, 200), width=10)
    d.line([284, y + 22, 362, y], fill=(90, 140, 190), width=10)
img.save(sys.argv[1] if len(sys.argv) > 1 else 'icon.png')
