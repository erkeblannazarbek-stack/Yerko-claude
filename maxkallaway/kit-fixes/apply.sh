#!/bin/bash
# maxkallaway-kit үшін Linux (бұлт сессиясы) түзетулері. Қайта іске қосуға болады (идемпотент).
# Қолдану: bash setup.sh-тан КЕЙІН -> bash <репо>/maxkallaway/kit-fixes/apply.sh
set -e
K=${1:-$HOME/maxkallaway-kit}
[ -d "$K/engine" ] || { echo "kit табылмады: $K"; exit 1; }
python3 - "$K" <<'PY'
import sys, re
K = sys.argv[1]
def fix(path, old, new, label):
    p = f'{K}/engine/{path}'; s = open(p).read()
    if new in s: print(f'ok (бұрын қолданылған): {label}'); return
    if old not in s: print(f'!! табылмады, қолмен тексер: {label}'); return
    open(p, 'w').write(s.replace(old, new, 1)); print(f'қолданылды: {label}')
# 1) Mac-тың videotoolbox декодері Linux-та кадр бермейді
p = f'{K}/engine/render.py'; s = open(p).read()
if "'-hwaccel', 'videotoolbox', " in s:
    open(p, 'w').write(s.replace("'-hwaccel', 'videotoolbox', ", "")); print('қолданылды: videotoolbox алынды')
else: print('ok: videotoolbox жоқ')
# 2) videos.py-да nosub=True -> біздің субтитр салынбайды (видеоның өз субтитрі бар болса)
fix('render.py', "    if c: blend(fr, *sub_img(", "    if c and not cfg.get('nosub'): blend(fr, *sub_img(", 'nosub опциясы')
# 3) KW_CARD_Y орта айнымалысы -> карточка биіктігі (әдепкі 590; бет жабылса ~900)
fix('kw_render.py', "CARD_Y = 590 ", "CARD_Y = int(os.environ.get('KW_CARD_Y', 590)) ", 'KW_CARD_Y опциясы')
PY
# 4) faster-whisper 1.2 жаңа av 17+ нұсқасымен ашылмайды (metadata_errors қатесі)
python3 -c "import av,sys; sys.exit(0 if int(av.__version__.split('.')[0])<17 else 1)" 2>/dev/null \
  && echo "ok: av $(python3 -c 'import av;print(av.__version__)')" \
  || { python3 -m pip install -q --disable-pip-version-check "av>=14,<17" 2>&1 | grep -v WARNING || true; echo "қолданылды: av<17"; }
find "$K/engine" -name __pycache__ -prune -exec rm -rf {} +
echo "kit-fixes дайын"
