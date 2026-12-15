# Yerko-claude: maxkallaway монтаж

Видео монтажы maxkallaway нұсқаулығымен жасалады:
https://github.com/shalabaymaksat/maxkallaway-kit/blob/main/SKILL.md
Пайдаланушымен қазақша сөйлес.

## Сессия басында (SKILL.md 0-қадамынан КЕЙІН міндетті)
```bash
[ -d ~/maxkallaway-kit ] && git -C ~/maxkallaway-kit pull -q || git clone -q --depth 1 https://github.com/shalabaymaksat/maxkallaway-kit ~/maxkallaway-kit
bash ~/maxkallaway-kit/setup.sh
bash maxkallaway/kit-fixes/apply.sh      # Linux түзетулері — онсыз рендер құлайды
```
- Орта: **reels-standard** (Drive + Hugging Face ашық). Default ортада Drive жабық — сонда ауыс.
- `apply.sh` не істейді: Mac-тың videotoolbox декодерін алады, `av<17` қояды,
  `nosub=True` (videos.py) және `KW_CARD_Y` (карточка биіктігі) опцияларын қосады.

## Бекітілген шешімдер
- Видеода өз субтитрі бар болса: `videos.py`-да `nosub=True`, карточка `KW_CARD_Y=900`
  (y=590 спикердің бетін жабады). Рендер: `KW_CARD_Y=900 bash $E/run.sh N`.
- Финал рендерден бұрын мәтін/хук/карточка жоспарын пайдаланушыға бекіттір.

## Жобалар
- `maxkallaway/projects/video1` — артрит/Биоколлаген рилсі, хук A “БУЫНЫҢЫЗ АУЫРА МА?”,
  `nosub=True`, `KW_CARD_Y=900`. Дайыны: `maxkallaway/ready/video1/01_IMG_3311.mp4`.
