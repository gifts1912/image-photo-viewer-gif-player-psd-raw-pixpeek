# vendor/magick-wasm

PixPeek 用的 ImageMagick WebAssembly 版：[`@imagemagick/magick-wasm`](https://github.com/dlemstra/magick-wasm) 0.0.47，
**按它的公开构建脚本自己重编的，去掉了 HEIC 和 liquid rescale**。`package.json` 里的依赖 `@imagemagick/magick-wasm` 指向这个目录。

## 为什么不用 npm 上的那一份

npm 上的 `magick.wasm` 静态链接了 libheif 和 libde265（HEVC 解码器）。产品决定不分发 HEVC 解码器，所以把它们从构建里整个拿掉，
而不是只在代码里不调用。顺带拿掉了只为 liquid rescale 服务的 liblqr、glib、libffi（都是 LGPL）。

| | npm 上的 0.0.47 | 这一份 |
| --- | --- | --- |
| `magick.wasm` 大小 | 15,647,232 字节 | 10,524,011 字节 |
| HEIC / HEIF（libheif 1.23、libde265 1.1） | 有 | **没有** |
| AVIF（经 libheif，用 aom） | 有 | 没有（PixPeek 的 AVIF 由浏览器解） |
| liquid rescale（liblqr、glib、libffi） | 有 | 没有 |
| 其余（TIFF、PSD、JPEG XL、相机 RAW、OpenEXR、JPEG 2000、WebP、PNG、JPEG 等） | 有 | 有，同样的版本 |

## 和上游的差别（全部在 `build/build-in-container.sh` 里）

1. 从 ImageMagick 官方预编的依赖包（`ImageMagick/Dependencies` 的 `wasm-x86-static.zip`，发布号 `2026.12.05.2320`）里删掉
   `libde265`、`libheif`、`libaom`、`liblqr`、`glib`（gio、gobject、gmodule、gthread）、`libffi` 的静态库、头文件、pkg-config 文件和许可证。
2. ImageMagick 的 `configure` 加 `--without-heic --without-lqr`。
3. Magick.Native 的 `CMakeLists.txt` 链接清单里去掉 `${LIBHEIF}`、`${LIBLQR}`、`${LIBGLIB}`。
4. 链接选项去掉 `-s EMBIND_AOT=1`：libheif 是唯一用到 embind 的库，它不在了这个选项会让链接失败。

源码一行没改：ImageMagick `7f2697b5`（7.1.2-37）、Magick.Native `2026.1207.1204`、magick-wasm `0.0.47`、emscripten 6.0.6。

## 核对

- `shasum -a 256 dist/x86/magick.wasm`：`c79320dd95370ea039dfde522995e8c314ebcb53be5b212f155b3a96d72d9dde`
- 在 `magick.wasm` 里找不到这些字符串：`de265`、`libheif`、`heif_`、`HEVC`、`hevc`、`x265`、`lqr_`、`glib`（npm 上那一份里这些大多能找到，例如 `de265`、`libheif`、`HEVC`、`hvc1`）。
  `test/built.test.ts` 每次构建都查一遍安装包里的这个文件。
- 运行时：`Magick.delegates` 里没有 `heic`、`lqr`；拿一张 HEIC 让它读，报 `NoDecodeDelegateForThisImageFormat`（`test/decode.test.ts`）。
- `NOTICE` 是这次构建生成的，只列了真正链接进去的库。

## 里面还有什么许可证

| 库 | 许可证 | 说明 |
| --- | --- | --- |
| ImageMagick、magick-wasm、Magick.Native | Apache-2.0（ImageMagick License） | |
| LibRaw 0.22（相机 RAW） | **LGPL-2.1 或 CDDL-1.0，二选一** | 现在唯一剩下的 LGPL 系的库，见下 |
| FreeType | FTL 或 GPLv2，二选一 | 取 FTL（BSD 风格，要求署名） |
| libjxl、OpenEXR、Imath、libtiff、libwebp、OpenJPEG、OpenJPH、libpng、libjpeg-turbo、lcms2、highway、brotli、bzip2、zlib、zstd、libxml2 | BSD / MIT / zlib 类 | |

**LibRaw**：它是双许可证，可以选 CDDL-1.0。CDDL 是按文件的弱著佐权，没有“用户能重新链接”的要求：分发可执行形式时要说明它的源码在哪里能拿到、
带上许可证文本；我们没有改 LibRaw 的任何文件，用的是 ImageMagick 官方预编的 0.22.3，源码在 <https://github.com/LibRaw/LibRaw>。
即使按 LGPL-2.1 看，这个目录也满足第 6 条的一种做法：`magick.wasm` 是单独的文件，随包附了完整的重编脚本（`build/rebuild.sh`），
用户可以换上自己改过的 LibRaw 重新链接出一份来替换。要不要彻底不带 LibRaw（那就没有相机 RAW 了）是产品决定，见产品 README。

## 怎么重编

```sh
mkdir -p ~/pixpeek-magick-build
vendor/magick-wasm/build/rebuild.sh ~/pixpeek-magick-build
```

要 docker。工作目录必须在 docker 能挂载的地方（用 colima 时是主目录下面，不能是 `/tmp`）。升级 magick-wasm 时改脚本里的三个版本号：
magick-wasm 的标签，以及那个版本的 `package.json` 里 `@dlemstra/magick-native` 的版本（就是 Magick.Native 的标签）。
