# Flash Arcade — уеб емулатор за Flash игри / web Flash emulator

**▶ Играй на живо / Play live: https://flash-arcade-2is.pages.dev**

Браузърен емулатор, който пуска оригиналните SWF игри през **Ruffle 0.8.0** (self-hosted, без CDN — WASM файловете са в repo-то и се сглобяват при build).

## Игри
- 🐲 Drago Adventure (580×380)
- 🏃 Dutchman's Dash (600×300)
- 🥊 Hobo (600×450)
- Бутон „Качи свой SWF“ за собствени файлове

## Функции
- Цял екран (fullscreen) с видими тъч контроли, опит за заключване в landscape
- Телефонни контроли според играта (D-pad + бутони), менютата се тапват като с мишка
- Клавиатура и физически геймпад (Gamepad API)

## Технологии
HTML · CSS · Vanilla JavaScript · Ruffle (WASM) · Cloudflare Pages (build: `bash build.sh`, изход `dist`)

## Пускане локално
`python3 -m http.server` в папката с готовите файлове и отвори http://localhost:8000
