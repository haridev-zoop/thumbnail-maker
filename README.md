# Zoop Thumbnail Maker

Internal tool: an employee drops in a product photo, types the title, sizes and an optional tag,
and gets a finished live-stream thumbnail in the house style. The styles are designed in Figma
("Banners 3.0 and thumbnails" → thumbnails → new_iterations). The app renders them in code.

- `app/index.html`: the whole app. The **Glitch** style is implemented, matching the `glitched` frame.
- `app/vendor/bg-removal.js`: bundled `@imgly/background-removal@1.4.5` (runs in the browser).
- `app/bg/`: model files. Run `scripts/fetch-model.sh` once after cloning.
- `app/assets/sample-shoes.webp`: the sample photo from the Figma frame.

Run locally: `scripts/fetch-model.sh && python3 -m http.server -d app 8000`
