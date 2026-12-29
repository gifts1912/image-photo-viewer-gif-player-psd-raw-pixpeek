# 图片查看器与动图播放 · PixPeek（`dsh-image-photo-viewer-gif-player-psd-raw-pixpeek`）

在 DeepSeek Harness 里点一个图片文件，右侧栏就把它打开，包括自带预览看不了的格式。免费试用 5 次，之后一次支付 ¥19.9 开通终身会员，不自动续费。内置示例不计次。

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

点右侧栏的“+”，再点 **PixPeek** 卡片，可以先看内置示例。
