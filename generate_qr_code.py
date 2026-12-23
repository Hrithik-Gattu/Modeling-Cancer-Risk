# Install the lightweight qrcode and pillow libraries
!pip install -q qrcode[pil]

import qrcode
from PIL import Image, ImageDraw

# ---------------------------------------------------------
# 1. Enter Your Public GitHub Repository URL
# ---------------------------------------------------------
github_url = "https://github.com/Hrithik-Gattu/Modeling-Cancer-Risk"

# ---------------------------------------------------------
# 2. Generate High-Resolution Navy QR Code
# ---------------------------------------------------------
qr = qrcode.QRCode(
    version=2,
    error_correction=qrcode.constants.ERROR_CORRECT_H,  # High error correction for easy phone scanning
    box_size=16,
    border=3,
)
qr.add_data(github_url)
qr.make(fit=True)

# Render using your display board's signature Deep Navy (#1B365D)
qr_img = qr.make_image(fill_color="#1B365D", back_color="white").convert("RGB")

# ---------------------------------------------------------
# 3. Add a Clean Caption Label Below the QR Code
# ---------------------------------------------------------
width, height = qr_img.size
labeled_img = Image.new("RGB", (width, height + 75), "white")
labeled_img.paste(qr_img, (0, 0))

draw = ImageDraw.Draw(labeled_img)
caption = "SCAN FOR PYTHON CODE & RAW DATA"

# Center the caption text below the QR matrix
text_bbox = draw.textbbox((0, 0), caption, font_size=24)
text_width = text_bbox[2] - text_bbox[0]
draw.text(
    ((width - text_width) / 2, height + 15),
    caption,
    fill="#1B365D",
    font_size=24,
)

# Save at 300 DPI for sharp printing
labeled_img.save("github_repo_qr.png", dpi=(300, 300))
print("Saved print-ready QR code as github_repo_qr.png!")
