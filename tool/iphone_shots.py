"""Turn Android screenshots (1080x2340) into iPhone-proportioned screens.

Removes the Android status bar (top 77 px) and navigation bar (bottom 135 px),
then grows the app's own background to iPhone 15 proportions (1080x2339):
a 150 px status area on top and a 61 px home-indicator area at the bottom,
filled from the app's first / last pixel rows (blurred, feathered) so nothing
on screen is duplicated. Writes JPGs plus meta.json with each screen's top
colour so the frame can pick dark or light status-bar ink.

usage: python tool/iphone_shots.py <src_dir> <out_dir> NAME=OUTNAME ...
"""
import json, sys
from pathlib import Path
from PIL import Image, ImageFilter

STATUS, NAV, TOP, BOTTOM, W = 77, 135, 150, 61, 1080
QUALITY = 95 if '--hq' in sys.argv else 90

def band(row: Image.Image, height: int) -> Image.Image:
    return row.resize((W, height), Image.BILINEAR).filter(ImageFilter.GaussianBlur(10))

def convert(src: Path) -> tuple[Image.Image, tuple[int, int, int]]:
    im = Image.open(src).convert('RGB')
    if im.size != (W, 2340):  # e.g. a phone screenshot shared at a smaller size
        im = im.resize((W, 2340), Image.LANCZOS)
    content = im.crop((0, STATUS, W, im.height - NAV))
    h = content.height
    out = Image.new('RGB', (W, TOP + h + BOTTOM))
    out.paste(band(content.crop((0, 2, W, 3)), TOP + 24), (0, 0))
    out.paste(band(content.crop((0, h - 3, W, h - 2)), BOTTOM + 24), (0, TOP + h - 24))
    # Feather the joins so the fill melts into the screen.
    mask = Image.linear_gradient('L').resize((W, 24))  # 0 at top → 255 at bottom
    out.paste(content.crop((0, 0, W, 24)), (0, TOP), mask)
    out.paste(content.crop((0, 24, W, h - 24)), (0, TOP + 24))
    out.paste(content.crop((0, h - 24, W, h)), (0, TOP + h - 24), mask.transpose(Image.FLIP_TOP_BOTTOM))
    top = out.crop((0, 0, W, TOP)).resize((1, 1), Image.BOX).getpixel((0, 0))
    return out, top

def main() -> None:
    src_dir, out_dir = Path(sys.argv[1]), Path(sys.argv[2])
    out_dir.mkdir(parents=True, exist_ok=True)
    meta_path = out_dir / 'meta.json'
    meta = json.loads(meta_path.read_text()) if meta_path.exists() else {}
    for pair in [a for a in sys.argv[3:] if a != '--hq']:
        name, out_name = pair.split('=')
        img, top = convert(src_dir / f'{name}.png')
        img.save(out_dir / f'{out_name}.jpg', quality=QUALITY, optimize=True, progressive=True)
        lum = 0.299 * top[0] + 0.587 * top[1] + 0.114 * top[2]
        meta[out_name] = {'top': '#%02x%02x%02x' % top, 'ink': 'dark' if lum > 150 else 'light'}
    meta_path.write_text(json.dumps(meta, indent=1))

if __name__ == '__main__':
    main()
