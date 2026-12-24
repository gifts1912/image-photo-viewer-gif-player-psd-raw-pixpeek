#!/bin/bash
# 在 emscripten/emsdk 容器里按 Magick.Native 的公开脚本编 magick.wasm，去掉 HEIC（libheif、libde265、aom）和 liquid rescale（liblqr、glib、libffi）。
set -e
cd /work/Magick.Native
git config --global --add safe.directory '*'
apt-get update -qq && apt-get install -y -qq unzip curl > /dev/null
cd src/ImageMagick && ./checkout.sh --no-configure --dependencies-artifact wasm-x86-static.zip && cd ../..
(cd build/wasm-x86 && ./install.build-tools.sh)
echo "== dependencies shipped by ImageMagick/Dependencies:"; ls /tmp/dependencies/lib | tr '\n' ' '; echo; ls /tmp/dependencies/license | tr '\n' ' '; echo
# 这些库整个拿掉：静态库、头文件、pkg-config、许可证
for lib in de265 heif aom lqr glib gio gobject gmodule gthread ffi; do
  rm -f /tmp/dependencies/lib/lib${lib}*.a /tmp/dependencies/lib/pkgconfig/*${lib}*.pc
done
rm -rf /tmp/dependencies/include/libheif /tmp/dependencies/include/libde265 /tmp/dependencies/include/aom /tmp/dependencies/include/lqr-1 /tmp/dependencies/include/glib-2.0 /tmp/dependencies/lib/glib-2.0
for name in de265 heif aom lqr glib ffi; do rm -f /tmp/dependencies/license/*${name}*; done
echo "== left:"; ls /tmp/dependencies/lib | tr '\n' ' '; echo; ls /tmp/dependencies/license | tr '\n' ' '; echo
sed -i 's/--without-threads --without-lzma"/--without-threads --without-lzma --without-heic --without-lqr"/' build/wasm-x86/settings.sh
grep IMAGEMAGICK_OPTIONS build/wasm-x86/settings.sh
sed -i '/^    \${LIBHEIF}$/d; /^    \${LIBLQR}$/d; /^    \${LIBGLIB}$/d' src/Magick.Native/CMakeLists.txt
# libheif 是唯一用到 embind 的库；它不在了，EMBIND_AOT 这个链接选项要一起去掉，否则链接器找不到 embind 的占位符
sed -i 's/ -s EMBIND_AOT=1//' src/Magick.Native/CMakeLists.txt
grep -c "EMBIND_AOT" src/Magick.Native/CMakeLists.txt || true
(cd src/ImageMagick/ImageMagick && ../../../build/shared/build.imagemagick.sh wasm x86 Q8)
grep -E "HEIC|LQR|RAW_R|JXL|TIFF|OPENEXR|WEBP" /tmp/ImageMagick/include/ImageMagick-7/MagickCore/magick-baseconfig.h | head -20
(cd src/Magick.Native && ../../build/shared/build.native.sh wasm x86 Q8 && ../../build/wasm-x86/copy.native.sh ../../artifacts wasm x86)
ls -la artifacts
echo BUILD-DONE
