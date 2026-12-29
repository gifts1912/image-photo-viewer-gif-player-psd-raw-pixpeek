# Image Viewer & GIF Player · PixPeek (`dsh-image-photo-viewer-gif-player-psd-raw-pixpeek`)

Click an image file in DeepSeek Harness and it opens in the right sidebar, including formats the built-in preview cannot show. Try 5 files for free, then pay ¥19.9 once for lifetime access. Built-in examples do not count.

- **Formats**: PSD/PSB, TIFF, AVIF, JPEG XL, camera RAW (CR2, CR3, NEF, ARW, DNG, RAF, ORF, RW2, PEF and more), TGA, DDS, OpenEXR, Radiance HDR, JPEG 2000, QOI, PCX, PNM, plus PNG, JPEG, GIF, WebP, BMP, ICO and SVG. Illustrator `.ai` files saved with PDF compatibility open page by page.
- **Animations**: GIF, APNG and animated WebP play with pause, frame-by-frame stepping, a frame slider and 0.25x to 4x speed. The frame count and duration are shown.
- **Viewing**: zoom at the pointer, pan, fit to window, 100%, rotate, previous and next image of the same folder, the pages of a multi-page TIFF, and an info panel with dimensions, file size, bit depth and EXIF (camera, lens, exposure, date, GPS).
- **For the model**: an `image_info` tool that reads the format, size and EXIF of a local image.
- **Try the example** in the welcome hint opens two built-in examples; no file is needed.

PixPeek takes over PNG, JPEG, GIF, WebP, BMP, ICO and SVG as well. The built-in preview stays one click away in the viewer menu of the preview toolbar.

**HEIC / HEIF**: PixPeek does not include a decoder for these (the images are HEVC video frames). On macOS it asks the system's own converter (`sips`) and shows the result; on Windows and Linux it explains that the format needs support from the operating system.

**Limits**: EPS needs a PostScript interpreter, which is not included; only the preview stored inside an EPS file is shown. Camera RAW is developed with the camera's defaults. EXR and HDR are shown at 8 bits. Layered files show the merged image. Images over 120 megapixels (250 for formats the browser decodes) and files over 512 MB are not decoded; images over 40 megapixels are shown scaled down.

**Privacy**: images and their metadata are read and decoded on your computer by a page served from 127.0.0.1; they are never uploaded. Like the other Yunfan plugins, PixPeek sends anonymous usage counts (event names only, no file names or contents) and fetches the list of recommended plugins; `DO_NOT_TRACK=1` turns both off.

Decoders: the browser itself, ImageMagick compiled to WebAssembly without HEIC (LibRaw, libjxl, OpenEXR, libtiff and others) and PDF.js. Licenses are in `THIRD_PARTY_NOTICES.txt`.

https://zhiyuanv.com/pixpeek.html

To see the built-in sample first, click “+” in the right sidebar and pick the **PixPeek** card.
