param(
    [string]$Remote = "origin",
    [string]$Branch = "",
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

$extraPaths = @(
    "C:\Program Files\Git\cmd",
    "C:\Program Files\GitHub CLI"
)

foreach ($p in $extraPaths) {
    if ((Test-Path $p) -and ($env:PATH -notlike "*$p*")) {
        $env:PATH = "$p;$env:PATH"
    }
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "找不到 git 執行檔，請確認已安裝 Git。"
}

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "找不到 gh 執行檔，請確認已安裝 GitHub CLI。"
}

gh auth status | Out-Null
if ($LASTEXITCODE -ne 0) {
    throw "GitHub CLI 尚未登入或認證失效，請先執行 gh auth login。"
}

if ([string]::IsNullOrWhiteSpace($Branch)) {
    $Branch = (git branch --show-current).Trim()
    if ([string]::IsNullOrWhiteSpace($Branch)) {
        throw "無法判斷目前分支，請透過 -Branch 參數指定。"
    }
}

$env:GIT_TERMINAL_PROMPT = "0"

$pushArgs = @(
    "-c", "credential.helper=",
    "-c", "credential.helper=!gh auth git-credential",
    "push"
)
if ($DryRun) {
    $pushArgs += "--dry-run"
}
$pushArgs += @($Remote, $Branch)

& git @pushArgs
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

& git status
