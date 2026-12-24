# Image Viewer & GIF Player · PixPeek

Image viewer and GIF player: image preview for PSD, TIFF, AVIF, JPEG XL, camera RAW, PNG, JPG and WebP in the sidebar. A photo viewer, PSD viewer and RAW viewer. Step GIF and APNG frame by frame. Zoom, rotate, EXIF. Free; decoded locally.

![PixPeek in the DeepSeek Harness sidebar](packages/harness/screenshots/02-gif-en.png)

## Install

```bash
dsh plugin --profile web add dsh-image-photo-viewer-gif-player-psd-raw-pixpeek
```

Desktop app: replace `web` with `desktop`, or search for `PixPeek` in the plugin market.

## What it does

Click an image file in DeepSeek Harness and it opens in the right sidebar, including formats the built-in preview cannot show. Free.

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

## Rebuilding the image decoder

`magick.wasm` in the package contains LibRaw (LGPL-2.1 / CDDL-1.0). How it was built, with exact versions, and the scripts to rebuild or replace it are in [`vendor/magick-wasm`](vendor/magick-wasm/README.md).

## 图片查看器与动图播放 · PixPeek

图片查看器与动图播放：看图软件式的图片预览与照片查看，支持PSD查看、TIFF、AVIF、JPEG XL、相机RAW照片和PNG、JPG、WebP。GIF逐帧播放、暂停、调速，可缩放、旋转、EXIF查看。免费，本机解码不上传。

![DeepSeek Harness 侧栏里的 PixPeek](packages/harness/screenshots/01-gif-zh.png)

安装：`dsh plugin --profile web add dsh-image-photo-viewer-gif-player-psd-raw-pixpeek`（桌面版把 `web` 换成 `desktop`，或在插件市场搜索 PixPeek）。

在 DeepSeek Harness 里点一个图片文件，右侧栏就把它打开，包括自带预览看不了的格式。免费。

- **格式**：PSD/PSB、TIFF、AVIF、JPEG XL、相机 RAW（CR2、CR3、NEF、ARW、DNG、RAF、ORF、RW2、PEF 等）、TGA、DDS、OpenEXR、Radiance HDR、JPEG 2000、QOI、PCX、PNM，以及 PNG、JPEG、GIF、WebP、BMP、ICO、SVG。Illustrator 的 `.ai` 文件（保存时勾了“创建 PDF 兼容文件”的）可以逐页看。
- **动图**：GIF、APNG、动态 WebP 可以暂停、逐帧、拖到任意一帧，0.25 到 4 倍速播放，并显示帧数和时长。
- **查看**：以指针为中心缩放、拖动平移、适应窗口、100%、旋转，同目录上一张和下一张，多页 TIFF 翻页；信息面板里有尺寸、文件大小、位深和 EXIF（相机、镜头、曝光、拍摄时间、位置）。
- **给模型用**：`image_info` 工具，读本机图片的格式、尺寸和 EXIF。
- 欢迎提示里的**体验示例**打开两张内置示例，不需要任何文件。

PNG、JPEG、GIF、WebP、BMP、ICO、SVG 也由 PixPeek 打开；想用自带预览，在预览工具栏的“打开方式”里点一下就换回去。

**HEIC / HEIF**：PixPeek 不带这种格式的解码器（里面的图像是 HEVC 视频帧）。在 macOS 上它请系统自带的转换程序（`sips`）转好再显示；在 Windows 和 Linux 上会说明这种格式需要系统支持。

**限制**：EPS 要 PostScript 解释器才能画，这里没有带，只显示 EPS 文件里自带的预览图。相机 RAW 按相机默认参数显影。EXR、HDR 按 8 位显示。分层文件只显示合并后的画面。超过 1.2 亿像素（浏览器自己能解的格式是 2.5 亿）或超过 512 MB 的文件不解码；超过 4000 万像素的图缩小后显示。

**隐私**：图片和元数据由本机 127.0.0.1 上的页面在你的电脑上读取和解码，不上传。和其他云帆插件一样，PixPeek 会发送匿名使用计数（只有事件名，没有文件名和内容），并获取推荐插件的清单；设置 `DO_NOT_TRACK=1` 可以都关掉。

解码用的是浏览器自身、编译成 WebAssembly 且不含 HEIC 的 ImageMagick（含 LibRaw、libjxl、OpenEXR、libtiff 等）和 PDF.js。许可证见 `THIRD_PARTY_NOTICES.txt`。

https://zhiyuanv.com/pixpeek.html
