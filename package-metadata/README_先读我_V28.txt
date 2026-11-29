Book Reader 完整软件分享包 V28 — 先读我
软件组合：Obsidian 1.15.1 + Book Reader 自动统计 1.22.0
适用：Windows 10/11，x64（64 位）

本包提供完整的 Obsidian 运行文件和四个插件，解压后可离线部署。书籍需由收件人自己添加。安装过程使用独立应用目录、独立配置目录及新的空书库。

一、包含内容
1. Obsidian 1.15.1 Windows x64 运行文件。
2. EltonLabs Book Reader 4.1.1（插件 ID：elton-reader-books）。
3. bz Reader 1.7.2（插件 ID：bz-reader）。
4. Book Reader 自动统计 1.22.0（插件 ID：book-reader-auto-stats）。
5. Novel Reader 0.3.2（插件 ID：novel-reader）。
6. Install-BookReader.ps1 部署脚本、SHA256SUMS.json 校验清单、使用说明。

本包没有书籍、发件人的阅读记录、书评、批注、封面缓存、账号、API 密钥、私密密码或恢复码。新书库的密码和恢复码由收件人在首次使用私密功能时自行设置。

二、让 AI 安装
把完整压缩包和《AI安装指令_V28.txt》中的文字一起交给对方 AI。对方 AI 应先解压并阅读说明，核对 SHA256SUMS.json，再运行部署脚本；安装完成后检查空书架、版本和插件加载情况。

三、自己运行安装
先完整解压压缩包。在解压目录打开 Windows PowerShell，运行：

powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Install-BookReader.ps1"

该命令的执行策略只作用于这一次 PowerShell 进程。部署脚本自动建立空书库、中文界面、四插件启用配置和桌面快捷方式，并用独立配置目录启动软件。首次启动如显示第三方插件提示，确认启用本包的插件。

不需要安装 Node.js、Python、Calibre、REA、旧版 iRead 或开发工具。正常阅读可离线使用；搜索网络封面和网页剪藏需要联网。本地听书使用 Windows PowerShell、系统 System.Speech 组件与已安装的本机音色；缺少中文音色时，可在 Windows 的语音设置中添加中文语音。

四、默认位置和脚本参数
参数 VaultPath：书库目录；默认“文档\BookReader阅读库”。
参数 AppDirectory：软件运行目录；默认“%LOCALAPPDATA%\Programs\BookReader-1.22.0\Obsidian”。这里的 1.22.0 表示整套定制版本。
参数 ProfileDirectory：独立配置目录；默认“%LOCALAPPDATA%\BookReader\profile”。
参数 BackupDirectory：部署备份目录；默认“%LOCALAPPDATA%\BookReader\backups”。
开关 NoLaunch：完成部署后暂不启动。
开关 NoShortcuts：不创建快捷方式。

自定义目录示例：
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Install-BookReader.ps1" -VaultPath "E:\阅读库" -AppDirectory "E:\阅读软件\Obsidian" -ProfileDirectory "E:\阅读软件\独立配置" -BackupDirectory "E:\阅读软件\安装备份"

脚本会备份受影响的已有配置及程序，并保留既有书籍和个人数据。目标已存在时，先确认选中的是你希望使用的书库；不要把另一个人的书库数据文件覆盖进去。

五、开始阅读
1. 使用桌面快捷方式启动，打开新建的 BookReader 阅读库。
2. 把自己的 EPUB、PDF、FB2 放到库内“书籍”目录，打开 Book Reader 书库或“书房”。
3. 其他格式可在 bz Reader 中添加到它的书架；Markdown 小说可用 Novel Reader。
4. 命令面板（Ctrl+P）搜索“打开书房”或“打开自动阅读统计”。打开书后，右上角“纸书工具”集中提供版式、灯光、听书、书签与便条等入口。
5. 私密书库首次使用时自行设置密码，随后从“管理恢复码”设置并妥善保存自己的恢复码。输入框旁提供显示/隐藏及复制按钮。

六、安装到已有 Obsidian 书库
已有书库优先使用脚本的 VaultPath 参数。需要手动部署时，先关闭目标 Obsidian 并备份目标库的 .obsidian/plugins 及阅读数据；将本包四个插件各自的 main.js、styles.css、manifest.json 放入对应插件 ID 目录，保留原有 data.json 和其他个人数据文件。启用顺序为 Elton Book Reader、bz Reader、Book Reader 自动统计、Novel Reader；新库的 Elton 书籍目录设为“书籍”，阅读数据目录设为“Book Reader数据”。

完整 Obsidian 运行目录需要整体复制，不能只取 Obsidian.exe。独立安装用配套快捷方式启动，以沿用独立配置目录。

七、版本与使用范围
这是一套按上述版本配合验收的组合。自动统计、EPUB 正文兼容和 bz 数据保留适配了指定阅读器版本；不要单独自动升级阅读器。升级组合前先备份并重新验证兼容性。

自动阅读统计接入 EltonLabs Book Reader；bz 和 Novel 的阅读时间不并入该账本。Novel Reader 读取 Markdown。bz 的部分格式或附加功能遵循它自身的授权。扫描 PDF 的图片没有文字层时，需要先做 OCR 才能选字、文字批注或朗读；PDF 图形批注可用于固定页画面。私密书库提供软件内隐藏和访问控制，磁盘书籍文件保持普通文件。

八、验证说明
自定义插件 1.22.0 的源版本全套自动测试为 446/446 通过。分享包的空库部署、程序校验和冷启动以本包随附的分享安装验收记录为准；原开发环境的阅读记录和书籍导入结果没有随包迁移。

首次打开时如出现“信任仓库作者并启用插件”，由接收者或其 AI 点击该项；随后关闭设置窗口即可进入空书架。本次安装包含启用这四个插件的授权。
