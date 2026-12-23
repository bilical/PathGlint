# PathGlint

<img src="Resources/icon-src/pathglint-icon-1024.png" alt="PathGlint 应用图标" width="112">

轻量、原生、极速的 macOS 文件搜索工具。基于 [Oil Find](https://github.com/oil-oil/oil-find) 的 MIT 开源代码独立开发，不包含闭源付费模块或激活机制。

[English](README.md) · [GitHub Actions 构建产物](https://github.com/bilical/PathGlint/actions)

- 独立内存索引、实时增量更新、文件名及路径检索。
- 支持文件、程序、目录、拼音、通配符、正则和大小/类型筛选。
- 在「设置 → 通用」开启「搜索时包括文件夹路径」后，输入「项目 预算」可找到「项目资料/预算表.xlsx」。默认关闭。
- 「设置 → 资源占用」显示 CPU、常驻内存、主索引大小及本次运行的主索引写入量。写入量按应用保存的数据统计。
- 文件变化实时更新到内存。每 2 小时及正常退出时保存有变化的索引。首次扫描和手动重建会立即保存，自动恢复扫描的结果会合并到下次保存。支持文件克隆时，定时和退出保存可跳过未变化的数据块。
- Quick Look、Finder 操作、外置硬盘连接后检索。
- 默认快捷键 Shift + Command + F。
- 本地 AI 对话搜索默认关闭，可在设置中开启。

## 安装
适用于 Apple 芯片和 macOS 14 及以上。从 [GitHub Releases](https://github.com/bilical/PathGlint/releases) 下载经 Apple 公证的 DMG 或 ZIP，再将 `PathGlint.app` 拖到「应用程序」。

## 自行编译
需要 Swift 5.10 或更新版本。

```bash
git clone https://github.com/bilical/PathGlint.git
cd PathGlint
swift test
scripts/build-app.sh
```

本地构建产物位于 `build/PathGlint.app`，默认使用临时签名（ad-hoc signing）。运行 `scripts/package.sh` 可生成本地 ZIP 包。

## 独立性和隐私
应用 Bundle ID 为 `com.bilical.pathglint`，索引存储于 `~/Library/Application Support/PathGlint`。已移除应用内的联网更新组件，不移除或迁移原版 Oil Find 的数据。更新请手动下载新构建。保留原来的部分内部模块名以便后续合并改动。

不包含图片 OCR、文档正文检索、离线外置硬盘目录。上游网站源代码仅保留作为参考，不参与 App 构建或发布。

## 许可证
MIT，原作者 Lin Zhihuang（2026）。保留原始 [LICENSE](LICENSE) 与上游项目署名。本项目与上游商业产品无关联。
