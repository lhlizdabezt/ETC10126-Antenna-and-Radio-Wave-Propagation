"""Render the x-z cut used in BroadSide_EndFire_BaiHoc.m.

Run from the repository root with Python 3.10+ and Pillow 10+.
The animation highlights three fixed samples of the same pattern.
"""
from cmath import exp
from math import cos, isclose, pi, radians
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

OUT = Path(__file__).resolve().parents[1] / "assets" / "github"
INK, PANEL, WHITE = "#101e30", "#183048", "#f5f7f9"
MUTED, TEAL, GOLD = "#d0dee9", "#a4e6d6", "#ffcf80"
SAMPLES = (0, 60, 90)


def magnitude(angle):
    phase = 2 * pi * 0.3 * cos(radians(angle))
    return abs(sum(exp(1j * k * phase) for k in range(4))) / 4


def font(size, bold=False):
    names = ("arialbd.ttf", "DejaVuSans-Bold.ttf") if bold else ("arial.ttf", "DejaVuSans.ttf")
    for name in names:
        try:
            return ImageFont.truetype(name, size)
        except OSError:
            pass
    return ImageFont.load_default(size=size)


def frame(active):
    im = Image.new("RGB", (1200, 396), INK)
    draw = ImageDraw.Draw(im)

    def label(x, y, text, size, color=WHITE, bold=False, anchor="lm"):
        face = font(size, bold)
        bounds = draw.textbbox((x, y), text, font=face, anchor=anchor)
        assert 0 < bounds[0] < bounds[2] < im.width and 0 < bounds[1] < bounds[3] < im.height
        draw.text((x, y), text, font=face, fill=color, anchor=anchor)

    label(34, 39, "Four-element broadside array", 30, bold=True)
    label(34, 80, "Equal weights, 0.3 wavelength spacing, zero progressive phase", 20, MUTED)
    label(34, 132, "POLAR ANGLE", 16, TEAL, True)
    label(390, 132, "AMPLITUDE", 16, TEAL, True, "rm")
    for i, angle in enumerate(SAMPLES):
        y = 182 + 68 * i
        chosen = angle == active
        draw.rounded_rectangle((34, y - 26, 390, y + 26), radius=6, fill=PANEL)
        draw.rectangle((34, y - 19, 39, y + 19), fill=GOLD if chosen else PANEL)
        label(55, y, f"{angle} degrees", 20)
        label(370, y, f"{magnitude(angle):.4f}", 21, GOLD if chosen else WHITE, True, "rm")

    label(452, 132, "NORMALIZED ARRAY FACTOR", 16, TEAL, True)
    for angle in range(0, 181, 3):
        x = 457 + 11 * (angle // 3)
        value = magnitude(angle)
        draw.rectangle((x, 339 - round(170 * value), x + 6, 339), fill=GOLD if angle == active else TEAL)
    for angle in range(0, 181, 30):
        label(460 + 11 * (angle // 3), 364, str(angle), 16, MUTED, anchor="mm")
    label(1146, 364, "deg", 15, MUTED)
    return im


if __name__ == "__main__":
    assert isclose(magnitude(90), 1.0)
    assert all(isclose(magnitude(a), magnitude(180 - a), abs_tol=1e-12) for a in range(181))
    frames = [frame(a) for a in SAMPLES]
    OUT.mkdir(parents=True, exist_ok=True)
    frames[0].save(OUT / "course-evidence-preview.png")
    frames[0].save(OUT / "course-evidence-motion.gif", save_all=True,
                   append_images=frames[1:], duration=1800, loop=0, disposal=2)
