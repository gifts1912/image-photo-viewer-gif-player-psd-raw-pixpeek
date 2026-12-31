# Changelog

## 0.1.13 — 2026-12-31

增加图片解码不完整、动图仅显示首帧、JPEG 方向异常和缩小显示的诊断。开启「帮助改进」后，插件会自动上报文件格式、大小区间和脱敏诊断信息，不上传文件内容、路径或链接。可随时在隐私设置中关闭。

## 0.1.12 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.1.11 — 2026-12-30

更新公共组件，支持服务端配置相关工具推荐。

Update shared plugin components and support remotely configured related tools.

## 0.1.10 - 2026-12-30

- Keep the tool registration retry and improve account recovery after checkout.

## 0.1.8 (2026-12-29)

- Recheck files during writes and handle mislabeled images. Reduce memory use during image switching. Oversized animations decoded in WebAssembly show a first-frame preview.
- 改进写入中图片和错名文件的识别，减少切图内存占用。使用 WebAssembly 解码的超大动图会提示并显示首帧。

## 0.1.7 (2026-12-29)

- Try PixPeek with 5 files for free. Unlock lifetime access for ¥19.9 with a one-time payment. Built-in demos do not count.
- PixPeek 可免费试用 5 次，内置示例不计次。一次支付 ¥19.9 开通终身会员，无需续费。

## 0.1.6 (2026-12-29)

- Recheck images being written before reporting a failure. Recognize mislabeled raster images and preview SVG files missing their default namespace.

## 0.1.5 (2026-12-29)

- Retry a temporarily occupied tool name once during a DeepSeek Harness reload and cancel pending registration when the workspace closes.

## 0.1.4 (2026-12-28)

- Recognize PNG, JPEG, GIF and WebP data in mislabeled files handled by the advanced image decoder. Display the detected format after a successful retry.

## 0.1.3 (2026-12-28)

- Keep image inspection tools available after workspace changes in DeepSeek Harness.

## 0.1.2 (2026-12-26)

- Billing & Account UI: Remove legacy 7-day refund copy and in-plugin refund button across web panels, paywall banners, and skill guides.

## 0.1.1 (2026-12-25)

- DeepSeek Harness: the "+" page in the right sidebar now has a card for this plugin that says what it does; a click opens the plugin.
- DeepSeek Harness: when a session moves into a Git worktree, the plugin follows it there.
- DeepSeek Harness: introductions from several Yunfan plugins now share one card that leaves by itself and shows in at most two starts, instead of a strip per plugin.
- Fixed: copying from the panel now works in DeepSeek Harness.

## 0.1.0 (2026-12-24)

- First version, for DeepSeek Harness. Free.
- Opens PSD, TIFF, AVIF, JPEG XL, camera RAW, TGA, DDS, EXR, HDR and the usual image formats in the right sidebar.
- Plays GIF, APNG and animated WebP with pause, frame stepping and speed.
- Zoom, pan, rotate, previous and next image, multi-page TIFF, EXIF.
