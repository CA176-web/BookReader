[CmdletBinding()]
param(
    [string]$VaultPath = (Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'BookReader阅读库'),
    [string]$AppDirectory = (Join-Path $env:LOCALAPPDATA 'Programs\BookReader-1.22.0\Obsidian'),
    [string]$ProfileDirectory = (Join-Path $env:LOCALAPPDATA 'BookReader\profile'),
    [string]$BackupDirectory = (Join-Path $env:LOCALAPPDATA 'BookReader\backups'),
    [switch]$NoLaunch,
    [switch]$NoShortcuts
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2.0
$packageRoot = $PSScriptRoot
$utf8 = New-Object System.Text.UTF8Encoding($false)
function Write-JsonFile([string]$Path, $Value) {
    [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($Path)) | Out-Null
    $temporary = $Path + '.bookreader-' + [Guid]::NewGuid().ToString('N') + '.tmp'
    [IO.File]::WriteAllText($temporary, (ConvertTo-Json -InputObject $Value -Depth 60), $utf8)
    if ([IO.File]::Exists($Path)) { [IO.File]::Replace($temporary, $Path, [NullString]::Value) }
    else { [IO.File]::Move($temporary, $Path) }
}
function Full-Directory([string]$Path) {
    if ([string]::IsNullOrWhiteSpace($Path)) { throw '安装路径不能为空。' }
    $resolved = [IO.Path]::GetFullPath($Path).TrimEnd('\','/')
    if ($resolved -eq [IO.Path]::GetPathRoot($resolved).TrimEnd('\','/')) { throw '请选择具体文件夹，不能使用磁盘根目录。' }
    return $resolved
}
function Is-Within([string]$Child, [string]$Parent) {
    return $Child.Equals($Parent,[StringComparison]::OrdinalIgnoreCase) -or $Child.StartsWith($Parent+'\',[StringComparison]::OrdinalIgnoreCase)
}
if ($env:OS -ne 'Windows_NT' -or -not [Environment]::Is64BitOperatingSystem) { throw '本包适用于 Windows 10/11 x64。' }
if (($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') -or ($env:PROCESSOR_ARCHITEW6432 -eq 'ARM64')) { throw '本包是 x64 版，请在 x64 Windows 上安装。' }
$VaultPath = Full-Directory $VaultPath
$AppDirectory = Full-Directory $AppDirectory
$ProfileDirectory = Full-Directory $ProfileDirectory
$BackupDirectory = Full-Directory $BackupDirectory
$paths = @($VaultPath,$AppDirectory,$ProfileDirectory,$BackupDirectory)
for ($i=0;$i -lt $paths.Count;$i++) {
    if ((Is-Within $paths[$i] $packageRoot) -or (Is-Within $packageRoot $paths[$i])) { throw '安装、书库、配置和备份目录须与解压包分开。' }
    for ($j=$i+1;$j -lt $paths.Count;$j++) {
        if ((Is-Within $paths[$i] $paths[$j]) -or (Is-Within $paths[$j] $paths[$i])) { throw '程序、书库、配置和备份须使用互不嵌套的文件夹。' }
    }
}
$appExe = Join-Path $AppDirectory 'Obsidian.exe'
foreach ($proc in @(Get-CimInstance Win32_Process -Filter "Name='Obsidian.exe'" -ErrorAction SilentlyContinue)) {
    if (($proc.ExecutablePath -and $proc.ExecutablePath.Equals($appExe,[StringComparison]::OrdinalIgnoreCase)) -or ($proc.CommandLine -and $proc.CommandLine.Contains($ProfileDirectory))) {
        throw '请先正常退出这份 BookReader，再重新运行安装脚本。'
    }
}
$manifestFile = Join-Path $packageRoot 'SHA256SUMS.json'
$checks = Get-Content -LiteralPath $manifestFile -Raw -Encoding UTF8 | ConvertFrom-Json
foreach ($entry in $checks.files) {
    $relative = [string]$entry.path
    if ([IO.Path]::IsPathRooted($relative) -or ($relative -split '[\\/]') -contains '..') { throw '校验清单路径无效。' }
    $file = Join-Path $packageRoot $relative
    if (-not (Test-Path -LiteralPath $file -PathType Leaf)) { throw "安装文件缺失：$relative" }
    if ((Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -ne $entry.sha256) { throw "安装文件校验失败：$relative" }
}
$pluginVersions = [ordered]@{'elton-reader-books'='4.1.1';'bz-reader'='1.7.2';'book-reader-auto-stats'='1.22.0';'novel-reader'='0.3.2'}
$pluginRoot = Join-Path $VaultPath '.obsidian\plugins'
# A dedicated target avoids silently downgrading an unrelated application.
$appMarker = Join-Path $AppDirectory 'bookreader-runtime.json'
if ((Test-Path -LiteralPath $appExe) -and -not (Test-Path -LiteralPath $appMarker)) { throw '程序目录已有其他 Obsidian，请用新的 -AppDirectory。' }
foreach ($id in $pluginVersions.Keys) {
    $existingManifest = Join-Path (Join-Path $pluginRoot $id) 'manifest.json'
    if (Test-Path -LiteralPath $existingManifest) {
        $existing = Get-Content -LiteralPath $existingManifest -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($existing.version -ne $pluginVersions[$id]) { throw "目标库的 $id 版本不同，请使用新的空书库或先确认版本兼容。" }
    }
}
$backup = Join-Path $BackupDirectory ((Get-Date -Format 'yyyyMMdd-HHmmss')+'-'+[Guid]::NewGuid().ToString('N').Substring(0,8))
function Backup-Existing([string]$Source,[string]$Relative) {
    if (-not (Test-Path -LiteralPath $Source)) { return }
    $destination = Join-Path $backup $Relative
    [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($destination)) | Out-Null
    Copy-Item -LiteralPath $Source -Destination $destination -Recurse -Force
}
foreach ($id in $pluginVersions.Keys) { Backup-Existing (Join-Path $pluginRoot $id) ('plugins\'+$id) }
Backup-Existing (Join-Path $VaultPath '.obsidian\community-plugins.json') 'community-plugins.json'
Backup-Existing (Join-Path $ProfileDirectory 'obsidian.json') 'profile-obsidian.json'
[IO.Directory]::CreateDirectory($AppDirectory) | Out-Null
$runtime = Join-Path $packageRoot 'payload\Obsidian'
foreach ($item in Get-ChildItem -LiteralPath $runtime -Force) { Copy-Item -LiteralPath $item.FullName -Destination $AppDirectory -Recurse -Force }
Write-JsonFile $appMarker ([ordered]@{package='BookReader';version='1.22.0';obsidian='1.15.1';architecture='x64'})
foreach ($folder in @('书籍','阅读统计','Book Reader数据','.obsidian\plugins')) { [IO.Directory]::CreateDirectory((Join-Path $VaultPath $folder)) | Out-Null }
foreach ($id in $pluginVersions.Keys) {
    $destination = Join-Path $pluginRoot $id
    [IO.Directory]::CreateDirectory($destination) | Out-Null
    foreach ($name in @('main.js','manifest.json','styles.css')) {
        Copy-Item -LiteralPath (Join-Path (Join-Path $packageRoot ('payload\plugins\'+$id)) $name) -Destination (Join-Path $destination $name) -Force
    }
}
# Defaults are newly authored for sharing. Existing data always wins.
foreach ($file in Get-ChildItem -LiteralPath (Join-Path $packageRoot 'template') -Recurse -Force -File) {
    $relative = $file.FullName.Substring((Join-Path $packageRoot 'template').Length).TrimStart('\','/')
    $destination = Join-Path $VaultPath $relative
    if (-not (Test-Path -LiteralPath $destination)) {
        [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($destination)) | Out-Null
        Copy-Item -LiteralPath $file.FullName -Destination $destination
    }
}
$community = Join-Path $VaultPath '.obsidian\community-plugins.json'
$enabled = @()
if (Test-Path -LiteralPath $community) {
    $readEnabled = Get-Content -LiteralPath $community -Raw -Encoding UTF8 | ConvertFrom-Json
    foreach ($value in $readEnabled) {
        if ($value -isnot [string] -or [string]::IsNullOrWhiteSpace($value)) { throw '第三方插件启用列表格式无效，请先修复或改用新空书库。' }
        $enabled += $value
    }
}
$enabled = @($enabled | Where-Object { $_ -notin $pluginVersions.Keys }) + @($pluginVersions.Keys)
Write-JsonFile $community $enabled
[IO.Directory]::CreateDirectory($ProfileDirectory) | Out-Null
$profileConfig = Join-Path $ProfileDirectory 'obsidian.json'
if (Test-Path -LiteralPath $profileConfig) { $profile = Get-Content -LiteralPath $profileConfig -Raw -Encoding UTF8 | ConvertFrom-Json }
else { $profile = [pscustomobject]@{} }
if (-not $profile.PSObject.Properties['vaults']) { $profile | Add-Member NoteProperty vaults ([pscustomobject]@{}) }
$digest = [Security.Cryptography.SHA256]::Create()
try { $vaultId = ([BitConverter]::ToString($digest.ComputeHash([Text.Encoding]::UTF8.GetBytes($VaultPath.ToLowerInvariant())))).Replace('-','').Substring(0,16).ToLowerInvariant() }
finally { $digest.Dispose() }
foreach ($property in @($profile.vaults.PSObject.Properties)) { if ($property.Value.PSObject.Properties['open']) { $property.Value.open = $false } }
$vaultEntry = [pscustomobject]@{path=$VaultPath;ts=[DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds();open=$true}
$profile.vaults | Add-Member -MemberType NoteProperty -Name $vaultId -Value $vaultEntry -Force
$profile | Add-Member NoteProperty language 'zh' -Force
Write-JsonFile $profileConfig $profile
if (-not (Test-Path -LiteralPath (Join-Path $ProfileDirectory 'obsidian-user.json'))) { Write-JsonFile (Join-Path $ProfileDirectory 'obsidian-user.json') @{language='zh'} }
$arguments = '--user-data-dir="'+$ProfileDirectory+'"'
if (-not $NoShortcuts) {
    $shell = New-Object -ComObject WScript.Shell
    foreach ($directory in @([Environment]::GetFolderPath('Desktop'),(Join-Path ([Environment]::GetFolderPath('StartMenu')) 'Programs'))) {
        [IO.Directory]::CreateDirectory($directory) | Out-Null
        $shortcut = $shell.CreateShortcut((Join-Path $directory 'BookReader 阅读软件.lnk'))
        $shortcut.TargetPath=$appExe; $shortcut.Arguments=$arguments; $shortcut.WorkingDirectory=$AppDirectory; $shortcut.IconLocation=$appExe+',0'; $shortcut.Save()
    }
}
$receipt = [ordered]@{packageVersion='1.22.0';obsidianVersion='1.15.1';plugins=$pluginVersions;appDirectory=$AppDirectory;vaultPath=$VaultPath;profileDirectory=$ProfileDirectory;backupDirectory=$backup;installedAt=[DateTimeOffset]::Now.ToString('o');includedBooks=0}
Write-JsonFile (Join-Path $ProfileDirectory 'bookreader-install.json') $receipt
Write-Host "安装完成。书库：$VaultPath"
Write-Host '四个插件已启用。私密密码和恢复码由你首次使用时设置。'
if (-not $NoLaunch) { Start-Process -FilePath $appExe -ArgumentList $arguments -WindowStyle Normal }
$receipt | ConvertTo-Json -Depth 10
