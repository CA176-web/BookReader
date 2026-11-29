<h1 align="center">BookReader 阅读软件</h1>

<p align="center"><strong>把自己的书放进书房，阅读、批注、听书，记录每一天。</strong></p>

<p align="center">Windows 10/11 x64 · 中文界面 · 本地离线阅读 · V28 无书籍分享包</p>

<p align="center">
  <a href="https://github.com/CA176-web/BookReader/releases/download/v1.22.0-share.28/BookReader_Windows_x64_Offline_NoBooks_V28.zip"><img src="assets/readme/download_V1.svg" alt="下载完整软件 V28，约 155 MiB" height="48"></a>
  <a href="docs/安装说明_V1.md"><img src="assets/readme/install_V1.svg" alt="查看安装说明" height="48"></a>
  <a href="docs/使用说明_V1.md"><img src="assets/readme/guide_V1.svg" alt="查看使用说明" height="48"></a>
</p>

<p align="center"><a href="#界面预览">界面预览</a> · <a href="#主要功能">主要功能</a> · <a href="#三步开始阅读">三步安装</a> · <a href="https://github.com/CA176-web/BookReader/releases/tag/v1.22.0-share.28">Release 下载页</a> · <a href="checksums/BookReader_SHA256_V28.txt">SHA-256 校验</a></p>

这是一套基于 **Obsidian + 四个阅读插件** 的 Windows 软件组合，提供书房、阅读统计、批注、本地听书和 EPUB 制作。完整下载包约 **155 MiB**，包含主程序、插件和空书库模板，书籍由使用者自行添加。

## 界面预览

以下图片来自 **[Book Reader / EltonLabs 官方演示](https://eltonlabs.org/en/book-reader)**，展示基础阅读器的书库、阅读、批注及中文界面。图中书籍为官方演示内容，不随分享包提供。V28 定制书房与自动统计的功能见下方介绍；这些图片的来源与版本范围见[截图来源说明](docs/截图来源说明_V1.md)。

| 书库与阅读进度 | 双栏阅读 |
| :---: | :---: |
| [![Book Reader 官方书库界面：封面、阅读状态和进度](assets/screenshots/book-reader-library_V1.jpg)](assets/screenshots/book-reader-library_V1.jpg) | [![Book Reader 官方阅读界面：双栏排版](assets/screenshots/book-reader-reading_V1.jpg)](assets/screenshots/book-reader-reading_V1.jpg) |
| **高亮与批注** | **中文界面** |
| [![Book Reader 官方批注界面：高亮颜色与评论工具](assets/screenshots/book-reader-annotations_V1.jpg)](assets/screenshots/book-reader-annotations_V1.jpg) | [![Book Reader 官方中文设置界面](assets/screenshots/book-reader-chinese_V1.jpg)](assets/screenshots/book-reader-chinese_V1.jpg) |

点击图片可查看大图。

## 主要功能

| 想做什么 | 提供的功能 | 常用入口 |
| --- | --- | --- |
| 找书、整理书架 | 按书名与作者搜索，按格式与类别筛选，查看进度、评分和读完状态，调整书架布局 | `Ctrl+P` → **打开书房** |
| 阅读、做批注 | 双页与纵读、正文搜索、高亮评论、书签便条、PDF 图形批注 | 打开书籍 → **纸书工具** |
| 查看阅读统计 | 自动计时，查看日、周、月、年时长、活跃天数和读完数量 | `Ctrl+P` → **打开自动阅读统计** |
| 听书 | 使用 Windows 本机音色，调整语速与音量，暂停后续读 | **纸书工具** → **从这里听书** |
| 管理私密书籍 | 在软件界面中隐藏书籍、控制阅读入口，自行设置密码与恢复码 | 私密书库入口 |
| 做书与保存网页 | 编辑 EPUB 副本、从 TXT 替换正文、制作画册、交换批注，将公开网页保存为离线 EPUB | 书房 → **做书 / 网页剪藏** |

日常操作见 **[完整使用说明](docs/使用说明_V1.md)**。

## 三步开始阅读

### 1. 下载完整包

**[下载 BookReader V28 完整软件包](https://github.com/CA176-web/BookReader/releases/download/v1.22.0-share.28/BookReader_Windows_x64_Offline_NoBooks_V28.zip)**，核对 [SHA-256 校验文件](checksums/BookReader_SHA256_V28.txt)。完整包的文件名为：

```text
BookReader_Windows_x64_Offline_NoBooks_V28.zip
```

Release 页面中的 `Source code (zip / tar.gz)` 是本仓库资料快照。上面的完整软件包包含安装所需的主程序、四个插件及模板。

### 2. 完整解压并安装

完整解压后，进入 `BookReader_1.22.0_Windows_x64` 文件夹，阅读包内 README，校验 `SHA256SUMS.json`，在此目录打开 **Windows PowerShell** 并运行：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File '.\Install-BookReader.ps1'
```

首次提示时选择 **“信任仓库作者并启用插件”**，随后正常退出，并通过桌面或开始菜单中的 **BookReader 阅读软件** 快捷方式重新启动。

### 3. 放入自己的书

打开 Windows **“文档 → BookReader阅读库 → 书籍”**，放入自己的 EPUB、PDF 或 FB2。启动软件后按 `Ctrl+P`，运行 **“打开书房”** 即可浏览。

新书库从 **0 本书、0 阅读时长** 开始。已有目标库的书籍和个人数据会保留，模板仅补缺。自定义目录、完整校验命令、备份范围与常见问题见 **[安装说明](docs/安装说明_V1.md)**。

## 使用前了解这几点

- **统计范围**：自动阅读统计接入 Elton Book Reader 的活动正文；bz Reader 和 Novel Reader 的阅读时间不并入该账本。
- **离线与联网**：本地阅读可离线使用。公开书籍默认可按书名与作者联网补全封面，可在设置中关闭；网页剪藏需要联网。私密书籍使用本地封面。
- **私密功能**：密码和恢复码由使用者首次使用时设置。私密书库控制软件界面和访问入口，磁盘书籍仍为普通文件，不提供文件加密。
- **格式与音色**：Novel Reader 读取 Markdown；其他格式按 bz Reader 的支持与授权使用。本地听书依赖系统音色，扫描 PDF 选字和朗读需要文字层。

## 版本与资料

<details>
<summary><strong>查看组件版本与默认位置</strong></summary>

当前分享版本为 **V28**，整套定制版本与自动统计插件版本为 **1.22.0**。

| 组件 | 版本 | 插件 ID |
| --- | --- | --- |
| Obsidian Windows x64 | 1.15.1 | 主程序 |
| Book Reader / EltonLabs | 4.1.1 | `elton-reader-books` |
| bz Reader | 1.7.2 | `bz-reader` |
| Book Reader 自动统计 | 1.22.0 | `book-reader-auto-stats` |
| Novel Reader | 0.3.2 | `novel-reader` |

这套组合按表中版本配合使用，升级前先备份并检查兼容性。

| 内容 | 默认位置 |
| --- | --- |
| 书库 | Windows“文档”目录下的 `BookReader阅读库` |
| 书籍文件 | 书库中的 `书籍` 文件夹 |
| 软件目录 | `%LOCALAPPDATA%\Programs\BookReader-1.22.0\Obsidian` |
| 独立配置 | `%LOCALAPPDATA%\BookReader\profile` |
| 安装备份根目录 | `%LOCALAPPDATA%\BookReader\backups` |
| 快捷方式 | 桌面和开始菜单中的 **BookReader 阅读软件** |

自动备份覆盖受影响的已有插件和部分配置，完整范围见安装说明。

</details>

<details>
<summary><strong>查看下载校验值与本次核验范围</strong></summary>

完整 ZIP 的 SHA-256：

```text
545f8646cb63d36f7bf6b876267f8cdc33d4edb4d67c84af28d5f2f5148f711f
```

原包清单中的 104 个文件通过校验；安装后的 82 个主程序文件、12 个插件程序文件与原包一致。已完成默认目录部署、手动信任与程序重启。V28 定制书房显示和统计交互尚未完成本次界面验收，截图区展示的是上游基础阅读器官方示例。既有测试记录与本次复查分别记录在[版本说明](docs/版本说明_V1.md)中。

`package-metadata/Install-BookReader.ps1` 是原包脚本的查阅副本，需在完整解压包内运行。完整软件包提供它所需的 `payload` 与 `template` 文件。

</details>

| 资料 | 内容 |
| --- | --- |
| [安装说明](docs/安装说明_V1.md) | 下载、校验、部署参数、数据保留和故障处理 |
| [使用说明](docs/使用说明_V1.md) | 阅读、书房、统计、批注、听书、做书和私密功能 |
| [版本说明](docs/版本说明_V1.md) | 版本组合、核验结果与测试范围 |
| [第三方来源与授权说明](docs/第三方来源与授权说明_V1.md) | 各组件的官方来源和权利归属 |
| [截图来源说明](docs/截图来源说明_V1.md) | 四张官方界面图的原始地址及展示范围 |
| [原包文件清单](checksums/SHA256SUMS_V28.json) · [发布描述](package-metadata/release-manifest_V28.json) | 文件校验和机器可读版本信息 |

各第三方组件的版权、商标和使用条款归相应权利人。安装问题可在 **[Issues](https://github.com/CA176-web/BookReader/issues)** 反馈，附上错误信息和组件版本，提交前移除个人书籍内容、私密凭据及个人路径。
