#!/usr/bin/env python3
"""Rasterize ProductLens branding from SVG sources and reference art."""

from __future__ import annotations

from pathlib import Path

import cairosvg
from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parents[1]
BRANDING = ROOT / "assets" / "branding"
FONTS = ROOT / "assets" / "fonts"
NAVY = (7, 17, 31, 255)
CYAN = (125, 211, 252, 255)
WHITE = (255, 255, 255, 255)


def svg_to_png(svg_path: Path, png_path: Path, width: int, height: int | None = None) -> None:
    png_path.parent.mkdir(parents=True, exist_ok=True)
    cairosvg.svg2png(
        url=str(svg_path),
        write_to=str(png_path),
        output_width=width,
        output_height=height or width,
    )


def load_font(size: int, italic: bool = False, weight: int = 800) -> ImageFont.FreeTypeFont:
    name = "PlusJakartaSans-Italic.ttf" if italic else "PlusJakartaSans.ttf"
    path = FONTS / name
    if not path.exists():
        path = FONTS / "PlusJakartaSans.ttf"
    font = ImageFont.truetype(str(path), size=size)
    try:
        font.set_variation_by_axes([weight])
    except OSError:
        pass
    return font


def compose_app_icon() -> None:
    reference = Path("/opt/cursor/artifacts/assets/productlens-app-icon.jpg")
    icon = Image.new("RGBA", (1024, 1024), NAVY)
    if reference.exists():
        src = Image.open(reference).convert("RGBA")
        src = src.resize((1024, 1024), Image.Resampling.LANCZOS)
        icon = src
    else:
        mark = Image.open(BRANDING / "logo_mark.png").convert("RGBA")
        mark = mark.resize((760, 760), Image.Resampling.LANCZOS)
        x = (1024 - mark.width) // 2
        y = (1024 - mark.height) // 2 - 12
        icon.alpha_composite(mark, (x, y))
    icon.convert("RGB").save(BRANDING / "app_icon.png", "PNG", optimize=True)

    # Adaptive foreground: keep the mark in the safe zone with extra padding.
    foreground = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
    mark = Image.open(BRANDING / "logo_mark.png").convert("RGBA")
    mark = mark.resize((640, 640), Image.Resampling.LANCZOS)
    fx = (1024 - mark.width) // 2
    fy = (1024 - mark.height) // 2
    foreground.alpha_composite(mark, (fx, fy))
    foreground.save(BRANDING / "app_icon_foreground.png", "PNG", optimize=True)

    background = Image.new("RGB", (1024, 1024), NAVY[:3])
    background.save(BRANDING / "app_icon_background.png", "PNG", optimize=True)


def compose_splash() -> None:
    mark = Image.open(BRANDING / "logo_mark_light.png").convert("RGBA")
    mark = mark.resize((420, 420), Image.Resampling.LANCZOS)

    def draw_splash(size: tuple[int, int], path: Path) -> None:
        canvas = Image.new("RGBA", size, NAVY)
        glow = Image.new("RGBA", size, (0, 0, 0, 0))
        gdraw = ImageDraw.Draw(glow)
        cx, cy = size[0] // 2, int(size[1] * 0.42)
        gdraw.ellipse((cx - 220, cy - 220, cx + 220, cy + 220), fill=(47, 107, 255, 50))
        canvas.alpha_composite(glow.filter(ImageFilter.GaussianBlur(48)))
        canvas.alpha_composite(mark, (cx - mark.width // 2, cy - mark.height // 2))
        draw = ImageDraw.Draw(canvas)
        title_font = load_font(72)
        tag_font = load_font(28)
        title = "ProductLens"
        tag = "Discover. Compare. Buy Smart."
        tb = draw.textbbox((0, 0), title, font=title_font)
        tw = tb[2] - tb[0]
        draw.text(((size[0] - tw) / 2, cy + mark.height // 2 + 12), title, font=title_font, fill=WHITE)
        gb = draw.textbbox((0, 0), tag, font=tag_font)
        gw = gb[2] - gb[0]
        draw.text(((size[0] - gw) / 2, cy + mark.height // 2 + 96), tag, font=tag_font, fill=CYAN)
        canvas.convert("RGB").save(path, "PNG", optimize=True)

    draw_splash((1284, 2778), BRANDING / "splash_android.png")
    draw_splash((1284, 2778), BRANDING / "splash_ios.png")

    # Centered logo used by flutter_native_splash (transparent, no full-bleed UI).
    logo = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
    m = mark.resize((560, 560), Image.Resampling.LANCZOS)
    logo.alpha_composite(m, ((1024 - m.width) // 2, 80))
    draw = ImageDraw.Draw(logo)
    title_font = load_font(78)
    title = "ProductLens"
    tb = draw.textbbox((0, 0), title, font=title_font)
    tw = tb[2] - tb[0]
    draw.text(((1024 - tw) / 2, 680), title, font=title_font, fill=WHITE)
    logo.save(BRANDING / "splash_logo.png", "PNG", optimize=True)

    icon = Image.new("RGBA", (512, 512), (0, 0, 0, 0))
    small = mark.resize((420, 420), Image.Resampling.LANCZOS)
    icon.alpha_composite(small, ((512 - small.width) // 2, (512 - small.height) // 2))
    icon.save(BRANDING / "splash_icon.png", "PNG", optimize=True)

    lockup_ref = Path("/opt/cursor/artifacts/assets/productlens-logo-lockup.jpg")
    if lockup_ref.exists():
        Image.open(lockup_ref).convert("RGB").save(BRANDING / "logo_lockup_reference.png", "PNG", optimize=True)


def main() -> None:
    svg_to_png(BRANDING / "logo_mark.svg", BRANDING / "logo_mark.png", 1024)
    svg_to_png(BRANDING / "logo_compact.svg", BRANDING / "logo_compact.png", 512)
    svg_to_png(BRANDING / "logo_mark_light.svg", BRANDING / "logo_mark_light.png", 1024)
    svg_to_png(BRANDING / "logo_full.svg", BRANDING / "logo_full.png", 1840, 512)
    compose_app_icon()
    compose_splash()
    print("Branding raster assets generated.")


if __name__ == "__main__":
    main()
