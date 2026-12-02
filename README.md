# 袁宇宙AI · 发布包

Photoshop 插件「袁宇宙AI」的公开分发与在线更新入口。本仓库只放安装包和更新清单，不含源码。

## 在线更新协议

插件读取仓库根目录的 update.json：version / sha256 / size / url / notes / pubDate。

- version 必须大于本地 panel/manifest.json 的 version 才会提示更新
- 下载后必须校验 sha256，不一致直接拒绝安装
- 只允许 https，只信任本仓库 releases 域

## 手动安装

1. 下载对应版本的 zip
2. 解压覆盖到原来的插件目录（升级.cmd 会把旧面板目录改名备份）
3. 双击 升级.cmd
