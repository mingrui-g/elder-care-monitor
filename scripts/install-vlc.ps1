$ErrorActionPreference = 'Stop'
try {
    $vlc = @("$env:ProgramFiles\VideoLAN\VLC\vlc.exe", "${env:ProgramFiles(x86)}\VideoLAN\VLC\vlc.exe") |
        Where-Object { Test-Path $_ } | Select-Object -First 1
    if (-not $vlc) {
        if (-not [Environment]::Is64BitOperatingSystem) {
            throw '此安装脚本适用于 64 位 Windows 10/11。'
        }
        $installer = Join-Path $env:TEMP 'elder-care-vlc-3.0.24-win64.exe'
        $url = 'https://download.videolan.org/pub/videolan/vlc/3.0.24/win64/vlc-3.0.24-win64.exe'
        Write-Host '1/3 正在从 VideoLAN 官方地址下载 VLC 3.0.24，请等待。'
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $installer -TimeoutSec 120
        $expectedHash = 'd711e1e1fe52052748c39080c7dce63f6b7e4c315efedf1774a3f1957b782ff3'
        if ((Get-FileHash $installer -Algorithm SHA256).Hash -ne $expectedHash) {
            throw '下载文件校验失败，未执行安装。'
        }
        Write-Host '2/3 正在安装。Windows 如询问是否允许安装，请确认 VideoLAN 安装程序。'
        $process = Start-Process -FilePath $installer -ArgumentList '/S' -Verb RunAs -Wait -PassThru
        if ($process.ExitCode -ne 0) {
            throw "安装程序退出码：$($process.ExitCode)"
        }
        $vlc = "$env:ProgramFiles\VideoLAN\VLC\vlc.exe"
        if (-not (Test-Path $vlc)) {
            throw '没有找到安装后的 VLC，请检查安装结果。'
        }
    }
    Write-Host '3/3 VLC 已找到，正在打开。请在 VLC 中按 Ctrl+N 输入视频地址。'
    Start-Process -FilePath $vlc
} catch {
    Write-Host "未完成：$($_.Exception.Message)" -ForegroundColor Red
    Write-Host '请保留这段错误文字。此脚本没有读取摄像头密码或修改摄像头设置。'
    exit 1
}
