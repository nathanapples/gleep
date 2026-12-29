# gleep

A picture editor that feels like Paint, with better text boxes and word art.

![gleep with a picture open](docs/screenshot.png)

## What it does

- **Text and word art:** click-to-type text boxes, a large font list, stackable bends, and effects such as outlines, shadows, glows and 3D depth
- **Pictures:** open or drop in several images, layer them, crop, retouch, and apply filters, including grain and lo-fi looks
- **Shapes and drawing:** shapes with fills and gradients, plus pencil, brush, marker and spray tools
- **Tabs and layers:** several pictures open at once, saved automatically
- **Files:** opens PNG, JPEG and other common images. Exports PNG, JPEG, WebP, PDF, TIFF, GIF and BMP, and prints

## Install on Windows

Download `gleep-setup.exe` from the Releases page and run it. The app isn't code-signed, so Windows may show "Windows protected your PC". Click **More info**, then **Run anyway**.

## Run it from the source

You need [Node.js](https://nodejs.org).

```
npm install
npm start
```

To build the Windows installer, run this on a Windows PC. The result lands in `dist/`.

```
npm run dist
```

You can also open `src/index.html` directly in a browser. "Open with" from Windows and saving straight over a file need the desktop app.

## Run it with Docker

This serves the browser version of gleep, so you can use it from any device on your network. You need [Docker](https://docs.docker.com/get-docker/) with Compose.

```
docker compose up -d --build
```

Then open `http://localhost:8080`, or use the server's address from another device. To use a different port, change `8080` in `docker-compose.yml`. After pulling a new version, run the same command again.

- Pictures stay in the browser you made them in. Nothing is uploaded to the server, so your open tabs don't follow you to another device.
- There is no login, so keep it on a network you trust.
- "Open with" and saving straight over a file need the desktop app. Saving downloads a file instead.
- Browsers only allow **Copy picture** on `localhost` or over HTTPS.

## What's where

| Path | What it is |
| --- | --- |
| `src/index.html` | The whole editor: page, styles and code in one file |
| `app/` | The desktop window around it (Electron) |
| `build/` | App icon and installer settings |
| `scripts/prepare.js` | Copies the editor into the app and bundles its fonts |
| `Dockerfile`, `docker-compose.yml` | The browser version, served from a container |

The interface uses the Figtree and Fredoka fonts, both under the SIL Open Font License. Most other fonts in the list load from Google Fonts when picked, so they need an internet connection.
