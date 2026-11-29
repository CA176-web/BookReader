# BookReader 1.22.0 · 无书籍离线分享包 V28

面向 Windows 10/11 x64 的完整离线部署包，包含 Obsidian 主程序、四个阅读插件、空书库模板、PowerShell 安装脚本和文件校验清单。

## 下载文件

- `BookReader_Windows_x64_Offline_NoBooks_V28.zip`：完整运行文件和安装材料，162,500,294 字节，约 155 MiB。
- `BookReader_SHA256_V28.txt`：上述原始 ZIP 的 SHA-256 校验值。

请下载上面的完整分享包。页面自动生成的 Source code 压缩包只包含仓库中的文档、校验清单和脚本查阅副本。

```text
545f8646cb63d36f7bf6b876267f8cdc33d4edb4d67c84af28d5f2f5148f711f  BookReader_Windows_x64_Offline_NoBooks_V28.zip
```

## 安装

完整解压 ZIP，进入 `BookReader_1.22.0_Windows_x64`，阅读 README 并校验 `SHA256SUMS.json` 后，在 Windows PowerShell 运行：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File '.\Install-BookReader.ps1'
```

首次提示时选择“信任仓库作者并启用插件”，再正常退出并通过配套快捷方式重启。默认在 Windows“文档”下创建 `BookReader阅读库`，在桌面和开始菜单创建 **BookReader 阅读软件** 快捷方式。将自己的书籍放入书库的 `书籍` 文件夹。

详细步骤：[安装说明](https://github.com/CA176-web/BookReader/blob/main/docs/安装说明_V1.md)；日常操作：[使用说明](https://github.com/CA176-web/BookReader/blob/main/docs/使用说明_V1.md)。

## 组件版本

| 组件 | 版本 |
| --- | --- |
| Obsidian | 1.15.1 |
| Book Reader / EltonLabs | 4.1.1 |
| bz Reader | 1.7.2 |
| Book Reader 自动统计 | 1.22.0 |
| Novel Reader | 0.3.2 |

## 数据与功能范围

分享包不含书籍、个人阅读记录或他人凭据。新库从零本书、零阅读时长开始；已有目标库的数据保留。私密密码和恢复码由使用者首次使用时自行设置，私密书库不加密磁盘文件。

正常阅读可离线使用；网络封面查找与网页剪藏需要联网。自动阅读统计接入 Elton Book Reader，bz Reader 和 Novel Reader 的阅读时间不并入该账本。完整主程序与插件按本次版本组合部署，升级前先备份。

## 核验范围

原始包的 104 项大小和 SHA-256 校验通过；安装后 82 个运行文件及 12 个插件程序文件与原包一致。已完成 Windows PowerShell 默认目录部署、手动信任和程序重启。空书房显示与统计交互尚未完成本次界面验收。

版本与既有测试说明见[版本说明](https://github.com/CA176-web/BookReader/blob/main/docs/版本说明_V1.md)，第三方归属见[来源与授权说明](https://github.com/CA176-web/BookReader/blob/main/docs/第三方来源与授权说明_V1.md)。
