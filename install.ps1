# 袁宇宙AI · Windows 终端安装
# 用法（任选其一）：
#   irm https://raw.githubusercontent.com/Panghooo/YuanoAI/main/install.ps1 | iex
#   pwsh -File install.ps1 -Dir "D:\Apps"
# 做的事：取最新版包 → 核对大小与 SHA256 → 解压到固定目录 → 把面板装进 Photoshop 的 Plug-ins → 拉起后台助手
# 说明：包放在任何可写位置都行，不要放到 Photoshop 的 Plug-ins 目录里。
[CmdletBinding()]
param(
  [string]$Dir = (Join-Path ([Environment]::GetFolderPath('MyDocuments')) '袁宇宙AI-Win'),
  [string]$Proxy = $env:YJ_PROXY
)

$ErrorActionPreference = 'Stop'

$RAW = 'https://raw.githubusercontent.com/Panghooo/YuanoAI/main'
$CDN = 'https://cdn.jsdelivr.net/gh/Panghooo/YuanoAI@main'
$CURL = Join-Path $env:SystemRoot 'System32\curl.exe'
if (-not (Test-Path $CURL)) { $CURL = (Get-Command curl.exe -ErrorAction SilentlyContinue).Source }

function Say($text) { Write-Host "[袁宇宙AI] $text" }
function Fail($text) { throw $text }

# 取一个仓库里的文件：先直连 raw，再直连 jsDelivr，给了代理才补一轮走代理的。
# 用系统自带 curl，避开 Invoke-WebRequest 吞掉系统代理设置的行为（国内最常见的失败原因）。
function Fetch-Remote([string]$path, [string]$dest) {
  $targets = @("$RAW/$path", "$CDN/$path")
  $attempts = @()
  foreach ($u in $targets) { $attempts += @{ url = $u; proxy = $null } }
  if ($Proxy) { foreach ($u in $targets) { $attempts += @{ url = $u; proxy = $Proxy } } }
  $last = ''
  foreach ($a in $attempts) {
    if ($CURL) {
      $cargs = @('-fsSL', '--retry', '2', '--max-time', '900', '-A', 'yuanuzhou-installer', '-o', $dest)
      if ($a.proxy) { $cargs += @('-x', $a.proxy) }
      $cargs += $a.url
      & $CURL @cargs 2>$null | Out-Null
      $code = $LASTEXITCODE
      if ($code -eq 0 -and (Test-Path $dest) -and (Get-Item $dest).Length -gt 0) { return }
      $last = "curl 退出码 $code"
    } else {
      try {
        if ($a.proxy) { Invoke-WebRequest -UseBasicParsing -Uri $a.url -OutFile $dest -TimeoutSec 900 -Proxy $a.proxy }
        else { Invoke-WebRequest -UseBasicParsing -Uri $a.url -OutFile $dest -TimeoutSec 900 }
        if ((Test-Path $dest) -and (Get-Item $dest).Length -gt 0) { return }
      } catch { $last = $_.Exception.Message }
    }
  }
  Fail "取不到 $path（$last）。国内网络常需要代理，可加参数重试：-Proxy http://127.0.0.1:7899"
}

function Get-RemoteText([string]$path) {
  $dest = Join-Path $tmp ('remote-' + [Guid]::NewGuid().ToString('N').Substring(0, 6) + '.txt')
  Fetch-Remote $path $dest
  return [IO.File]::ReadAllText($dest)
}

function Find-Node {
  $cmd = Get-Command node -ErrorAction SilentlyContinue
  if ($cmd) { return $cmd.Source }
  foreach ($p in @("$env:ProgramFiles\nodejs\node.exe", "${env:ProgramFiles(x86)}\nodejs\node.exe")) {
    if (Test-Path $p) { return $p }
  }
  return $null
}

$tmp = Join-Path ([IO.Path]::GetTempPath()) ('yj-install-' + [Guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Force -Path $tmp | Out-Null
try {
  Say '读取更新清单…'
  $manifest = Get-RemoteText 'update.json' | ConvertFrom-Json
  if ($manifest.builds -and $manifest.builds.win) { $build = $manifest.builds.win }
  elseif (-not $manifest.builds -and "$($manifest.platform)" -in @('win', '')) { $build = $manifest }
  else { Fail '更新清单里没有 Windows 包' }

  $ver = "$($build.version)"
  $wantSize = [int64]$build.size
  $wantSha = "$($build.sha256)".ToLower()
  Say "目标版本 $ver"

  $zip = Join-Path $tmp "yuanyuzhou-ai-$ver-win.zip"
  Fetch-Remote "dist/yuanyuzhou-ai-$ver-win.zip" $zip
  $size = (Get-Item $zip).Length
  if ($wantSize -and $size -ne $wantSize) { Fail "包大小不对：期望 $wantSize 字节，实际 $size 字节，已中止" }
  if ($wantSha) {
    $sha = (Get-FileHash $zip -Algorithm SHA256).Hash.ToLower()
    if ($sha -ne $wantSha) { Fail "SHA256 校验不通过（期望 $($wantSha.Substring(0,12))…，实际 $($sha.Substring(0,12))…），已中止" }
  }
  Say '包校验通过'

  Add-Type -AssemblyName System.IO.Compression.FileSystem
  $ex = Join-Path $tmp 'ex'
  New-Item -ItemType Directory -Force -Path $ex | Out-Null
  [IO.Compression.ZipFile]::ExtractToDirectory($zip, $ex, [Text.Encoding]::UTF8)
  $root = Get-ChildItem $ex -Directory | Select-Object -First 1
  if (-not $root) { Fail '包结构不对：解压后没找到插件文件夹' }

  if (Test-Path $Dir) {
    Say "已存在 $Dir，覆盖更新…"
    Copy-Item -Path (Join-Path $root.FullName '*') -Destination $Dir -Recurse -Force
  } else {
    $parent = Split-Path $Dir -Parent
    if ($parent) { New-Item -ItemType Directory -Force -Path $parent | Out-Null }
    Move-Item -LiteralPath $root.FullName -Destination $Dir
  }
  Say "已解压到 $Dir"

  $node = Find-Node
  $major = 0
  if ($node) {
    try { $major = [int](& $node -e 'process.stdout.write(process.versions.node.split(".")[0])') } catch { $major = 0 }
  }
  if (-not $node -or $major -lt 22) {
    if (Get-Command winget -ErrorAction SilentlyContinue) {
      Say '未检测到 Node.js 22，正在用 winget 静默安装（通常 10–60 秒，最长等 2 分钟）…'
      try {
        $p = Start-Process winget -ArgumentList 'install','--id','OpenJS.NodeJS.LTS','-e','--silent','--accept-package-agreements','--accept-source-agreements' -PassThru -WindowStyle Hidden
        if (-not $p.WaitForExit(120000)) { Say 'winget 超时，继续检查是否已装好…' }
      } catch { }
      $node = Find-Node
      $major = 0
      if ($node) { try { $major = [int](& $node -e 'process.stdout.write(process.versions.node.split(".")[0])') } catch { $major = 0 } }
    }
  }
  if (-not $node -or $major -lt 22) {
    Fail '需要 Node.js 22 或更新版本（含 npm）：https://nodejs.org/zh-cn/download ，装好后重跑这条命令'
  }
  Say "Node.js $(& $node -v)"

  Push-Location $Dir
  try {
    $isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
    if ($isAdmin) {
      & $node install.mjs
      $code = $LASTEXITCODE
    } else {
      Say '面板要装进 Photoshop 的 Plug-ins（在 Program Files 下），需要一次管理员确认…'
      $p2 = Start-Process -FilePath $node -ArgumentList 'install.mjs' -WorkingDirectory $Dir -Verb RunAs -Wait -PassThru -WindowStyle Hidden
      $code = $p2.ExitCode
    }
    if ($code -ne 0) { Fail "面板没装进 Photoshop 的 Plug-ins，原因见 $Dir\安装.log" }
  } finally { Pop-Location }
  Say '面板已装进 Photoshop 的 Plug-ins'

  $wsf = Join-Path $Dir '后台启动.wsf'
  if (Test-Path $wsf) {
    Start-Process wscript.exe -ArgumentList "`"$wsf`"" -Wait
  } else {
    Start-Process $node -ArgumentList 'assistant.mjs','--background' -WorkingDirectory $Dir -WindowStyle Hidden
  }

  Say '安装完成'
  Say '打开 Photoshop → 插件 → 袁宇宙 AI；首次打开会自动建好工作目录（文档 / SmartEdit-Work）'
  Say '在「设置」里扫码登录即梦、连接 ChatGPT，就能开始出图'
}
finally {
  Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
