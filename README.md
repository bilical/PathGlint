# PathGlint

<img src="Resources/icon-src/pathglint-icon-1024.png" alt="PathGlint app icon" width="112">

A lightweight, native macOS instant file search app. **PathGlint is a fully open-source independent fork of [Oil Find](https://github.com/oil-oil/oil-find)**, using the MIT-licensed search engine, with no closed-source add-on or activation.

[简体中文](README.zh-CN.md) · [Builds on GitHub Actions](https://github.com/bilical/PathGlint/actions)

## Features
- Independent in-memory filename index, incremental file-system updates, and fast search.
- Search files, apps, and directories; pinyin, wildcards, regex, path, size, and type filters.
- Quick Look, Finder actions, keyboard navigation, and connected external drives.
- Optional on-device AI-topic search (disabled by default). It can be enabled in Settings.
- Default global shortcut: Shift–Command–F.

## Install
On Apple silicon with macOS 14 or newer, download the Apple-notarized DMG or ZIP from [GitHub Releases](https://github.com/bilical/PathGlint/releases) and move `PathGlint.app` to Applications.

## Build from source
Requires Swift 5.10 or newer.

```sh
git clone https://github.com/bilical/PathGlint.git
cd PathGlint
swift test
scripts/build-app.sh
```

The local build at `build/PathGlint.app` uses an ad-hoc signature by default. For a local ZIP archive, run `scripts/package.sh`.

## Privacy and independence
PathGlint uses its own bundle identifier (`com.bilical.pathglint`), preferences and local index (`~/Library/Application Support/PathGlint`). It does not check Oil Find's update server or contain the private Pro target. Updates are manual. Existing Oil Find installations and their data are not removed or migrated. The original internal module names are kept to make upstream merges easier.

No OCR, document-content search, or offline external-drive catalog is included. The upstream website directory is retained for reference and is not built or deployed as part of PathGlint.

## License
MIT. Original copyright © 2026 Lin Zhihuang. See [LICENSE](LICENSE), and [the upstream project](https://github.com/oil-oil/oil-find) for original attribution. PathGlint has no affiliation with the upstream commercial product.
