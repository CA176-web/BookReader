# BookReader 阅读软件

Windows x64 中文离线阅读分享包，将 Obsidian 与四个阅读插件放在一套独立环境中。提供书房、阅读计时、批注、书签、本地听书和 EPUB 制作功能，从空书库开始使用自己的书籍。

**当前分享版本：V28 · 定制插件版本：1.22.0 · 适用系统：Windows 10/11 x64**

## 下载与安装

打开 **[V28 完整软件下载页](https://github.com/CA176-web/BookReader/releases/tag/v1.22.0-share.28)**，在 Assets 中下载 `BookReader_Windows_x64_Offline_NoBooks_V28.zip`，约 155 MiB。

GitHub 自动生成的 **Source code (zip / tar.gz)** 只含本仓库的发布资料。安装软件需要上面的完整分享包，它包含主程序、插件和空书库模板。

1. 核对 [ZIP 的 SHA-256](checksums/BookReader_SHA256_V28.txt)，完整解压下载文件。
2. 进入 `BookReader_1.22.0_Windows_x64` 目录，阅读 `README_先读我_V28.txt`，校验 `SHA256SUMS.json`。
3. 在该目录打开 Windows PowerShell，运行：

   ```powershell
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File '.\Install-BookReader.ps1'
   ```

4. 首次出现提示时，选择 **“信任仓库作者并启用插件”**，随后正常退出，并通过 **BookReader 阅读软件** 快捷方式重新启动。
5. 将自己的 EPUB、PDF 或 FB2 放入书库的 `书籍` 文件夹。按 `Ctrl+P`，运行 **“打开书房”** 或 **“打开自动阅读统计”**。

详细步骤、完整校验命令、参数和已有数据处理见 **[安装说明](docs/安装说明_V1.md)**。

## 可以做什么

| 功能 | 使用方式 |
| --- | --- |
| 书房与书架 | 按书名、作者、格式或类别找书，调整书架布局，查看阅读进度与评价 |
| 自动阅读统计 | 在 Elton Book Reader 正文中阅读时计时，查看日、周、月、年时长与读完数量 |
| 阅读与批注 | 纸书双页、单页纵读、正文搜索、高亮、评论、书签、便条及 PDF 图形批注 |
| 本地听书 | 使用 Windows 本机音色，支持语速、音量和暂停续读 |
| 做书与整理 | 编辑 EPUB 副本，从 TXT 替换正文，制作图文画册，导入导出批注 |
| 私密书库 | 在软件界面中隐藏和控制入口，由使用者自行设置密码及恢复码 |
| 网页离线剪藏 | 将公开网页整理为离线 EPUB，需要联网获取网页 |

功能入口与使用范围见 **[使用说明](docs/使用说明_V1.md)**。自动统计账本接入 Elton Book Reader；bz Reader 和 Novel Reader 的阅读时间不并入该账本。

## 包含版本

| 组件 | 版本 | 插件 ID |
| --- | --- | --- |
| Obsidian Windows x64 | 1.15.1 | 主程序 |
| Book Reader / EltonLabs | 4.1.1 | `elton-reader-books` |
| bz Reader | 1.7.2 | `bz-reader` |
| Book Reader 自动统计 | 1.22.0 | `book-reader-auto-stats` |
| Novel Reader | 0.3.2 | `novel-reader` |

这套组合按表中版本配合使用，升级前备份并检查兼容性。

## 默认位置与数据

| 内容 | 位置 |
| --- | --- |
| 书库 | Windows“文档”目录下的 `BookReader阅读库` |
| 书籍文件 | 书库中的 `书籍` 文件夹 |
| 软件目录 | `%LOCALAPPDATA%\Programs\BookReader-1.22.0\Obsidian` |
| 独立配置 | `%LOCALAPPDATA%\BookReader\profile` |
| 安装备份根目录 | `%LOCALAPPDATA%\BookReader\backups` |
| 快捷方式 | 桌面和开始菜单中的 **BookReader 阅读软件** |

分享包不附带书籍、既有阅读记录、账号、私密密码或恢复码。首次新建书库显示零本书、零阅读时长；安装到已有目标目录时，脚本保留书籍和个人数据，模板仅补缺。自动备份覆盖受影响的已有插件和部分配置，完整备份范围见安装说明。

正常阅读可离线使用。公开书籍缺封面时，默认可以按书名和作者联网查找封面，可在设置中关闭；网页剪藏也需要联网。私密书籍使用本地封面。**私密书库控制软件界面和访问入口，磁盘上的书籍文件保持普通文件，不提供文件加密。**

## 校验与发布资料

完整 ZIP 的 SHA-256：

```text
545f8646cb63d36f7bf6b876267f8cdc33d4edb4d67c84af28d5f2f5148f711f
```

本次发布准备已核对原包清单中的 104 个文件，以及安装后的 82 个主程序文件和 12 个插件程序文件；已完成默认目录部署、手动信任及程序重启。书房显示和统计交互尚未完成本次界面验收。包内既有测试说明与本次复查分别记录在版本说明中。

- [安装说明](docs/安装说明_V1.md)
- [使用说明](docs/使用说明_V1.md)
- [版本说明与核验范围](docs/版本说明_V1.md)
- [第三方来源与授权说明](docs/第三方来源与授权说明_V1.md)
- [Release 发布说明](docs/Release发布说明_V1.md)
- [原包文件校验清单](checksums/SHA256SUMS_V28.json)
- [机器可读发布描述](package-metadata/release-manifest_V28.json)

`package-metadata/Install-BookReader.ps1` 是原包脚本的查阅副本，需在完整解压包内运行。仓库中不包含它所需的全部 `payload` 和 `template` 文件。

各第三方组件的版权、商标和使用条款归相应权利人，具体来源见第三方说明。请从本仓库的 [Issues](https://github.com/CA176-web/BookReader/issues) 反馈安装问题，描述错误信息和组件版本，提交前移除个人书籍内容、私密凭据和个人路径。
