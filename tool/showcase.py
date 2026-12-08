"""Builds the iPhone-framed showcase of the app screens, light and dark.

- docs/design/showcase.html links docs/screenshots/iphone/*.jpg; open it with
  #light or #dark to render one section to an image with headless Chrome.
- docs/showcase/sukkar-screens.html is one self-contained file (every screen
  embedded at high quality), scaled to the window, with a tap-to-enlarge view.

usage: python tool/showcase.py [--hq <dir of high-quality JPGs>]
"""
import base64
import json
import sys
from pathlib import Path

# First screen differs per theme: sign-up in light, sign-in in dark.
AUTH = {'light': 'حساب جديد', 'dark': 'تسجيل الدخول'}
SCREENS = [
    ('01-home', 'الرئيسية'), ('02-cakes', 'التورت'), ('03-product', 'تفاصيل المنتج'),
    ('04-cart', 'السلة'), ('05-checkout', 'الدفع'), ('06-confirm', 'تأكيد الطلب'),
    ('07-success', 'الطلب وصل'), ('08-tracking', 'تتبع لايف'), ('09-orders', 'طلباتي'),
    ('10-map', 'الفروع على الخريطة'), ('11-assistant', 'المساعد الذكي'), ('12-assistant-follow-up', 'سؤال تاني للمساعد'),
]
COPY = {
    'light': ('SUKKAR · ORDERING APP · LIGHT', 'حلويات، بلمسة واحدة.',
              'منيو بصور حقيقية، دفع وتتبع لايف للطلب، خريطة للفروع، ومساعد ذكي بيفهم مصري.'),
    'dark': ('SUKKAR · ORDERING APP · DARK', 'ونفس الإحساس في الدارك.',
             'نفس الشاشات بألوان الليل، بتتبع الموبايل لوحده أو تختارها بنفسك.'),
}
SIGNAL = '<svg viewBox="0 0 18 12"><rect x="0" y="8" width="3" height="4" rx="1"/><rect x="5" y="5.5" width="3" height="6.5" rx="1"/><rect x="10" y="3" width="3" height="9" rx="1"/><rect x="15" y="0" width="3" height="12" rx="1"/></svg>'
WIFI = '<svg viewBox="0 0 16 12"><path d="M8 11.6 5.5 9a3.5 3.5 0 0 1 5 0zM2.9 6.4a7.3 7.3 0 0 1 10.2 0L11.6 8a5.1 5.1 0 0 0-7.2 0zM.4 3.9a10.8 10.8 0 0 1 15.2 0L14.1 5.4a8.7 8.7 0 0 0-12.2 0z"/></svg>'
BATTERY = '<svg viewBox="0 0 27 13"><rect x=".6" y=".6" width="22.6" height="11.8" rx="3.6" fill="none" stroke-width="1.2" opacity=".45"/><rect x="2.4" y="2.4" width="19" height="8.2" rx="2.2"/><path d="M24.6 4.5v4a2.2 2.2 0 0 0 0-4z" opacity=".5"/></svg>'

def phone(mode: str, key: str, caption: str, meta: dict, src) -> str:
    name = f'{mode}-{key}'
    ink = meta[name]['ink']
    return f'''      <figure class="phone">
        <div class="device">
          <span class="btn action"></span><span class="btn vol-up"></span><span class="btn vol-down"></span><span class="btn power"></span>
          <div class="bezel"><div class="screen">
            <img src="{src(name)}" alt="{caption}">
            <div class="status ink-{ink}"><span class="time">9:41</span><span class="island"></span><span class="icons">{SIGNAL}{WIFI}{BATTERY}</span></div>
            <span class="home-bar ink-{ink}"></span>
          </div></div>
        </div>
        <figcaption>{caption}</figcaption>
      </figure>'''

def section(mode: str, meta: dict, src) -> str:
    eyebrow, title, sub = COPY[mode]
    screens = [('00-auth', AUTH[mode]), *SCREENS]
    phones = [phone(mode, k, c, meta, src) for k, c in screens]
    rows = '\n'.join('    <div class="row">\n' + '\n'.join(part) + '\n    </div>' for part in (phones[:7], phones[7:]))
    return f'''  <section class="{mode}" id="{mode}">
    <div class="eyebrow">{eyebrow}</div>
    <h1>{title}</h1>
    <p class="sub">{sub}</p>
{rows}
  </section>'''

CSS = '''
  * { box-sizing: border-box; margin: 0; }
  body { font-family: "IBM Plex Sans Arabic", system-ui, sans-serif; width: 2420px; }
  body.only-light .dark, body.only-dark .light { display: none; }
  section { padding: 70px 80px 40px; }
  .light { background: radial-gradient(90% 60% at 85% 0%, #fbe3e6 0%, rgba(251,227,230,0) 60%), linear-gradient(180deg, #fdf6f2 0%, #f6e4df 100%); color: #24140f; }
  .dark { background: radial-gradient(80% 55% at 50% 105%, #5a2229 0%, rgba(90,34,41,0) 70%), #120a08; color: #fbf1ec; }
  .eyebrow { font: 600 13px/1 "IBM Plex Sans Arabic"; letter-spacing: .24em; opacity: .5; direction: ltr; text-align: left; }
  h1 { font-size: 60px; font-weight: 700; letter-spacing: -1px; margin-top: 12px; }
  .sub { font-size: 20px; opacity: .72; margin-top: 8px; }
  .row { display: flex; gap: 44px; justify-content: center; margin-top: 46px; }
  .phone { width: 292px; text-align: center; }
  /* iPhone 15 Pro style: titanium rim, black bezel, side buttons. */
  .device { position: relative; border-radius: 56px; padding: 4px;
    background: linear-gradient(145deg, #c9ccd0 0%, #7d8186 22%, #b9bcc1 50%, #6f7378 78%, #c2c5c9 100%);
    box-shadow: 0 34px 60px -18px rgba(60,25,15,.45), 0 10px 22px -10px rgba(60,25,15,.35); }
  .dark .device { background: linear-gradient(145deg, #5d6066 0%, #2c2e32 25%, #4d5056 52%, #25272a 80%, #55585e 100%);
    box-shadow: 0 34px 70px -16px rgba(0,0,0,.8), 0 0 0 1px rgba(255,255,255,.04); }
  .bezel { background: #050506; border-radius: 52px; padding: 10px; }
  .screen { position: relative; border-radius: 43px; overflow: hidden; background: #000; }
  .screen img { display: block; width: 100%; }
  .btn { position: absolute; width: 4px; border-radius: 2px; background: linear-gradient(90deg, #6f7378, #c2c5c9); }
  .dark .btn { background: linear-gradient(90deg, #2c2e32, #5d6066); }
  .btn.action { left: -3px; top: 112px; height: 26px; }
  .btn.vol-up { left: -3px; top: 160px; height: 48px; }
  .btn.vol-down { left: -3px; top: 220px; height: 48px; }
  .btn.power { right: -3px; top: 176px; height: 76px; }
  .status { position: absolute; top: 0; left: 0; right: 0; height: 40px; display: flex; align-items: center;
    justify-content: space-between; padding: 5px 24px 0 36px; direction: ltr; }
  .status.ink-dark { color: #000; fill: #000; stroke: #000; }
  .status.ink-light { color: #fff; fill: #fff; stroke: #fff; }
  .time { font: 600 13.5px/1 -apple-system, "SF Pro Text", "Segoe UI", sans-serif; letter-spacing: -.2px; }
  .island { position: absolute; left: 50%; top: 10px; transform: translateX(-50%); width: 92px; height: 27px; border-radius: 16px; background: #000; }
  .icons { display: flex; gap: 3.5px; align-items: center; }
  .icons svg { height: 8.5px; width: auto; }
  .icons svg:last-child { height: 9.5px; }
  .home-bar { position: absolute; bottom: 7px; left: 50%; transform: translateX(-50%); width: 108px; height: 5px; border-radius: 3px; }
  .home-bar.ink-dark { background: rgba(0,0,0,.82); }
  .home-bar.ink-light { background: rgba(255,255,255,.85); }
  figcaption { margin-top: 18px; font-size: 16px; font-weight: 500; opacity: .6; }
'''

VIEWER_CSS = '''
  html, body { background: #120a08; }
  body { transform-origin: top right; }
  .phone { cursor: zoom-in; }
  .tabs { position: fixed; top: 16px; left: 50%; transform: translateX(-50%); z-index: 5; display: flex; gap: 6px;
    padding: 6px; border-radius: 99px; background: rgba(30,18,15,.7); backdrop-filter: blur(12px); font: 600 14px "IBM Plex Sans Arabic"; }
  .tabs a { color: #fbf1ec; text-decoration: none; padding: 8px 18px; border-radius: 99px; }
  .tabs a:hover { background: rgba(255,255,255,.12); }
  #lightbox { position: fixed; inset: 0; z-index: 10; display: none; align-items: center; justify-content: center; gap: 28px;
    flex-direction: column; background: rgba(10,5,4,.88); backdrop-filter: blur(6px); cursor: zoom-out; }
  #lightbox.open { display: flex; }
  #lightbox img { max-height: 86vh; max-width: 92vw; border-radius: 28px; box-shadow: 0 30px 80px rgba(0,0,0,.6); }
  #lightbox p { color: #fbf1ec; font: 500 18px "IBM Plex Sans Arabic"; }
'''

VIEWER_JS = '''
  // Fit the 2420 px-wide layout to the window, keeping full-resolution images.
  function fit() {
    const s = Math.min(1, window.innerWidth / 2420);
    document.body.style.transform = 'scale(' + s + ')';
    document.documentElement.style.height = (document.body.scrollHeight * s) + 'px';
  }
  addEventListener('load', fit); addEventListener('resize', fit);
  // Tap a phone to see that screen large.
  addEventListener('click', (e) => {
    const box = document.getElementById('lightbox');
    if (box.classList.contains('open')) { box.classList.remove('open'); return; }
    const fig = e.target.closest('.phone'); if (!fig) return;
    box.querySelector('img').src = fig.querySelector('img').src;
    box.querySelector('p').textContent = fig.querySelector('figcaption').textContent;
    box.classList.add('open');
  });
  addEventListener('keydown', (e) => { if (e.key === 'Escape') document.getElementById('lightbox').classList.remove('open'); });
'''

def page(meta: dict, src, viewer: bool) -> str:
    extra_css = VIEWER_CSS if viewer else ''
    script = VIEWER_JS if viewer else '''
  // #light or #dark renders one section only (used for the separate images).
  const mode = location.hash.slice(1);
  addEventListener('DOMContentLoaded', () => { if (mode) document.body.classList.add('only-' + mode); });
'''
    tabs = '<nav class="tabs"><a href="#light">لايت</a><a href="#dark">دارك</a></nav>' if viewer else ''
    lightbox = '<div id="lightbox"><img alt=""><p></p></div>' if viewer else ''
    return f'''<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>سكّر — شاشات الأبلكيشن</title>
<link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans+Arabic:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>{CSS}{extra_css}</style>
<script>{script}</script>
</head>
<body>
{tabs}
{section('light', meta, src)}
{section('dark', meta, src)}
{lightbox}
</body>
</html>
'''

def main() -> None:
    meta = json.loads(Path('docs/screenshots/iphone/meta.json').read_text())
    Path('docs/design/showcase.html').write_text(
        page(meta, lambda name: f'../screenshots/iphone/{name}.jpg', viewer=False), encoding='utf8')
    hq = Path(sys.argv[sys.argv.index('--hq') + 1]) if '--hq' in sys.argv else Path('docs/screenshots/iphone')
    def embedded(name: str) -> str:
        data = base64.b64encode((hq / f'{name}.jpg').read_bytes()).decode()
        return f'data:image/jpeg;base64,{data}'
    out = Path('docs/showcase/sukkar-screens.html')
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(page(meta, embedded, viewer=True), encoding='utf8')

if __name__ == '__main__':
    main()
