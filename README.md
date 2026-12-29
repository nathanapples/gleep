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

## Install on Linux

Download one of these from the Releases page. Both are for 64-bit Intel and AMD computers.

- **Ubuntu, Debian, Mint and similar:** `gleep-linux.deb`. Open it with your software installer, or run `sudo apt install ./gleep-linux.deb`. This also adds gleep to the app menu and to "Open with".
- **Other distributions:** `gleep-linux.AppImage`. Allow it to run in the file's properties, or with `chmod +x gleep-linux.AppImage`, then double-click it. Nothing is installed.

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

To build the Linux versions, run this on a Linux PC.

```
npm run dist:linux
```

You can also open `src/index.html` directly in a browser. "Open with" and saving straight over a file need the desktop app.

## What's where

| Path | What it is |
| --- | --- |
| `src/index.html` | The whole editor: page, styles and code in one file |
| `app/` | The desktop window around it (Electron) |
| `build/` | App icon and installer settings |
| `scripts/prepare.js` | Copies the editor into the app and bundles its fonts |

The interface uses the Figtree and Fredoka fonts, both under the SIL Open Font License. Most other fonts in the list load from Google Fonts when picked, so they need an internet connection.
