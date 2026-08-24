from __future__ import annotations

import math
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "assets" / "github" / "course-evidence-motion.gif"
PREVIEW = ROOT / "assets" / "github" / "course-evidence-preview.png"
WIDTH, HEIGHT = 1000, 360
FRAMES = 48


def font(name: str, size: int) -> ImageFont.FreeTypeFont:
    path = Path("C:/Windows/Fonts") / name
    if path.exists():
        return ImageFont.truetype(str(path), size)
    return ImageFont.load_default()


FONT_TITLE = font("segoeuib.ttf", 28)
FONT_BODY = font("segoeui.ttf", 16)
FONT_CARD = font("segoeuib.ttf", 17)
FONT_SMALL = font("segoeui.ttf", 13)

INK = (22, 22, 22, 255)
SURFACE = (38, 38, 38, 255)
HAIRLINE = (82, 82, 82, 255)
WHITE = (255, 255, 255, 255)
MUTED = (198, 198, 198, 255)
SUBTLE = (141, 141, 141, 255)
BLUE = (15, 98, 254, 255)
BLUE_LIGHT = (120, 169, 255, 255)


def centered_text(draw: ImageDraw.ImageDraw, box, text: str, fill, font_obj) -> None:
    left, top, right, bottom = box
    bounds = draw.textbbox((0, 0), text, font=font_obj)
    x = left + ((right - left) - (bounds[2] - bounds[0])) / 2
    y = top + ((bottom - top) - (bounds[3] - bounds[1])) / 2 - 1
    draw.text((x, y), text, fill=fill, font=font_obj)


def radiation_polygon(cx: float, cy: float, rotation: float, phase: float):
    points = []
    for degree in range(0, 361, 3):
        angle = math.radians(degree)
        lobe = 24 + 50 * abs(math.cos(angle - rotation)) ** (2.6 + 0.5 * phase)
        side = 6 * abs(math.sin(3 * (angle - rotation))) ** 4
        radius = lobe + side
        points.append((cx + radius * math.cos(angle), cy + 0.72 * radius * math.sin(angle)))
    return points


def make_frame(index: int) -> Image.Image:
    phase = index / FRAMES
    eased = 0.5 - 0.5 * math.cos(2 * math.pi * phase)
    image = Image.new("RGBA", (WIDTH, HEIGHT), INK)
    draw = ImageDraw.Draw(image)

    draw.rectangle((0, 0, 12, HEIGHT), fill=BLUE)
    draw.text((36, 28), "ETC10126 Course Evidence", fill=WHITE, font=FONT_TITLE)
    draw.text(
        (36, 68),
        "Derivations, MATLAB checks, exam workflows, and release-backed artifacts",
        fill=MUTED,
        font=FONT_BODY,
    )

    cards = [
        ("Field foundations", "Coordinates, power, far zone"),
        ("Antenna parameters", "Gain, polarization, Friis"),
        ("Arrays and propagation", "Broadside, endfire, link review"),
    ]
    active = index // 16
    for i, (title, subtitle) in enumerate(cards):
        top = 116 + i * 68
        border = BLUE if i == active else HAIRLINE
        width = 3 if i == active else 1
        draw.rectangle((36, top, 446, top + 52), fill=SURFACE, outline=border, width=width)
        draw.text((54, top + 9), title, fill=WHITE, font=FONT_CARD)
        draw.text((54, top + 31), subtitle, fill=MUTED, font=FONT_SMALL)

    draw.rectangle((488, 116, 964, 320), fill=SURFACE, outline=HAIRLINE, width=1)
    draw.text((510, 135), "Normalized array pattern", fill=MUTED, font=FONT_BODY)

    rotation = (math.pi / 2) * eased
    polygon = radiation_polygon(726, 226, rotation, eased)
    draw.polygon(polygon, fill=(15, 98, 254, 188))
    inner = radiation_polygon(726, 226, rotation + math.pi / 2, 1 - eased)
    draw.polygon(inner, fill=(120, 169, 255, 112))

    draw.rectangle((721, 172, 731, 288), fill=WHITE)
    for y in (184, 207, 230, 253, 276):
        draw.ellipse((718, y - 7, 734, y + 9), fill=INK, outline=WHITE, width=2)

    draw.line((510, 289, 942, 289), fill=HAIRLINE, width=1)
    mode = "Broadside emphasis" if eased < 0.5 else "Endfire emphasis"
    centered_text(draw, (548, 294, 904, 320), mode, MUTED, FONT_SMALL)
    return image


def main() -> None:
    OUT.parent.mkdir(parents=True, exist_ok=True)
    rgba_frames = [make_frame(i) for i in range(FRAMES)]
    rgba_frames[0].save(PREVIEW)
    frames = [frame.convert("P", palette=Image.Palette.ADAPTIVE, colors=128) for frame in rgba_frames]
    frames[0].save(
        OUT,
        save_all=True,
        append_images=frames[1:],
        duration=80,
        loop=0,
        optimize=True,
        disposal=2,
    )
    print(f"Wrote {OUT} ({OUT.stat().st_size} bytes, {FRAMES} frames)")
    print(f"Wrote {PREVIEW} ({PREVIEW.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
