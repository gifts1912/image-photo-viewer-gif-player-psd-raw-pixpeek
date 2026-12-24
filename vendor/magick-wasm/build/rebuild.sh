#!/bin/bash
# 重编 vendor/magick-wasm：按 dlemstra/Magick.Native 和 dlemstra/magick-wasm 的公开构建脚本，去掉 HEIC 和 liquid rescale。
# 需要：docker（能挂载工作目录）、git、node、npm。大约 15 分钟，其中容器里编 ImageMagick 约 10 分钟。
#   用法：vendor/magick-wasm/build/rebuild.sh <工作目录（空目录，要在 docker 能挂载的位置）>
# 版本都是钉死的：magick-wasm 0.0.47，对应的 Magick.Native 是 2026.1207.1204（ImageMagick 7.1.2-37），emscripten 6.0.6。
set -euo pipefail
work=$(cd "$1" && pwd)
here=$(cd "$(dirname "$0")" && pwd)
target=$(cd "$here/.." && pwd)

cd "$work"
git clone --depth 1 --branch 2026.1207.1204 https://github.com/dlemstra/Magick.Native.git
git clone --depth 1 --branch 0.0.47 https://github.com/dlemstra/magick-wasm.git
cp "$here/build-in-container.sh" "$work/"

# 1. 容器里编 magick.wasm 和它的 JS 胶水（build-in-container.sh 里写了拿掉哪些库、改了哪两个选项）
docker run --rm -v "$work":/work emscripten/emsdk:6.0.6 /work/build-in-container.sh

# 2. 按 Magick.Native 的发布步骤生成类型文件、组装成 @dlemstra/magick-native 包（x64 用同一份占位，PixPeek 不用它）
cd "$work/Magick.Native"
mkdir -p publish/wasm/files/x86 publish/wasm/files/x64
cp artifacts/* publish/wasm/files/x86/
cp artifacts/* publish/wasm/files/x64/
(cd src/wasm-file-creator && npm install && npm run build && npm run create-wasm-files)
(cd publish/wasm && ./publish.sh --version 2026.1207.1204)

# 3. 用这份原生库重建 magick-wasm 的 JS 封装（官方的 @dlemstra/magick-native 在 GitHub Packages 上，要登录才能下，这里换成本地这一份）
cd "$work/magick-wasm"
rm -f .npmrc package-lock.json
node -e '
const fs = require("fs");
const p = JSON.parse(fs.readFileSync("package.json", "utf8"));
p.devDependencies["@dlemstra/magick-native"] = "file:" + process.argv[1];
fs.writeFileSync("package.json", JSON.stringify(p, null, 4));
' "$work/Magick.Native/publish/wasm/files/dlemstra-magick-native-2026.1207.1204.tgz"
npm install
npm run build

# 4. 放回 vendor/
mkdir -p "$target/dist/x86"
cp dist/index.js dist/index.d.ts dist/index.umd.cjs "$target/dist/"
cp "$work/Magick.Native/artifacts/magick.wasm" "$target/dist/x86/magick.wasm"
cp "$work/Magick.Native/artifacts/NOTICE" "$target/NOTICE"
cp LICENSE "$target/LICENSE"
chmod 644 "$target/dist/x86/magick.wasm"
shasum -a 256 "$target/dist/x86/magick.wasm"
echo "检查：下面每一行都应该是 0"
for word in de265 libheif heif_ HEVC hevc x265 lqr_ glib; do printf "%-8s %s\n" "$word" "$(LC_ALL=C grep -c -a "$word" "$target/dist/x86/magick.wasm" || true)"; done
