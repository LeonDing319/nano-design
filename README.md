<div align="center">

<img src=".github/banner.svg" alt="Nano Design" width="800">

Turn any image into living motion.

[Website](https://nanodesign.app/)

<img src=".github/example-liquid.jpg" alt="The Liquid effect bending a portrait into blue waves, with its controls on the right" width="800">

<img src=".github/example-glitch.jpg" alt="The Glitch effect splitting a plaster bust into red, green, and blue, with its controls on the right" width="800">

</div>

# Nano Design

A design app that animates an image or a video into ASCII, Glitch, Liquid, or Marble art.

This repository is the core implementation of [nanodesign.app](https://nanodesign.app/).

## 🚀 Quick start

You need Git and Node.js 20.9 or newer.

macOS and Linux:

```bash
curl -fsSL https://nanodesign.app/install.sh | sh
```

Windows, in PowerShell:

```powershell
irm https://nanodesign.app/install.ps1 | iex
```

It downloads Nano Design into a `nano-design` folder in your home folder, builds it, starts it, and opens http://localhost:3000 in your browser. Run the same command again to start it later: it fetches the latest version first.

Doing it by hand:

```bash
git clone https://github.com/LeonDing319/nano-design.git
cd nano-design/nano-design
npm install
npm run dev
```

## ✨ Features

* **Four effects**: each one is animated and has its own set of controls.
  * **ASCII**: redraws the image in characters. Six character styles, including your own, with edge emphasis, a blurred background, a colour tint, and clip shapes.
  * **Glitch**: stripe displacement, RGB split, dots, corruption, and scanlines.
  * **Liquid**: bends the image with waves, and a mask keeps part of it still. It is the Flow tab in the app.
  * **Marble**: a flowing marble texture built from four colours, with veins and grain.
* **Images and videos in**: JPG, PNG, and WebP up to 10 MB, or MP4 up to 100 MB.
* **Six export formats**: PNG, JPEG, SVG, and PDF capture a single frame. GIF and MP4 keep the motion.
* **Presets**: 19 curated examples. Inspire loads one of them, and Randomize rolls new settings.
* **Saved designs**: bookmark a look and return to it later. Designs are stored in your browser.
* **Private by design**: every effect renders in your browser, so your files stay on your device.
* **English and Chinese**: the app follows your browser language, and you can switch at any time.

## 🎬 Examples

Each effect comes with a set of curated presets so you can preview the style instantly. Drop in your own image to remix any preset, or start from scratch.

<table>
<tr>
<td width="50%"><video src="https://github.com/user-attachments/assets/ef00dcea-b5e2-4f37-9764-a57a91deaf5a" controls></video></td>
<td width="50%"><video src="https://github.com/user-attachments/assets/1af3e727-3319-4d2f-b4c4-77e96ddf5eda" controls></video></td>
</tr>
<tr>
<td width="50%"><video src="https://github.com/user-attachments/assets/e5b23c12-0fe8-4bcb-8303-86d694b11b0c" controls></video></td>
<td width="50%"><video src="https://github.com/user-attachments/assets/1e3a6bd1-9cd7-455b-8c94-33b2ff8fd93b" controls></video></td>
</tr>
</table>

## 🛠️ Stack

Next.js, React, TypeScript, and Tailwind CSS. The effects are written by hand with Canvas and WebGL shaders.

## License

[MIT](LICENSE)
