$ErrorActionPreference = 'Stop'
try {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($identity)
    if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        throw '请右键 setup-china-gateway.cmd，选择以管理员身份运行。'
    }
    $tailscale = "$env:ProgramFiles\Tailscale\tailscale.exe"
    if (-not (Test-Path $tailscale)) {
        $tailscale = (Get-Command tailscale.exe -ErrorAction Stop).Source
    }
    $status = (& $tailscale status --json) | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0 -or $status.BackendState -ne 'Running') {
        throw '请先安装 Tailscale，并在此电脑完成登录。'
    }
    $camera = [Net.IPAddress]::Parse((Read-Host '请输入摄像头真实内网 IP（不要填示例）').Trim())
    if ($camera.AddressFamily -ne [Net.Sockets.AddressFamily]::InterNetwork) {
        throw '本次只设置 IPv4 摄像头地址。'
    }
    $cameraIp = $camera.ToString()
    Write-Host '正在检查这台电脑能否连接摄像头 TCP 554，请等待。'
    if (-not (Test-NetConnection $cameraIp -Port 554 -InformationLevel Quiet -WarningAction SilentlyContinue)) {
        throw '本机无法连接摄像头 TCP 554。请先完成本地 VLC 测试。'
    }
    $lanRoute = Find-NetRoute -RemoteIPAddress $cameraIp | Select-Object -First 1
    $vpnAdapters = @(Get-NetAdapter | Where-Object { $_.InterfaceDescription -like '*Tailscale*' -or $_.Name -like '*Tailscale*' })
    if ($vpnAdapters.Count -ne 1 -or -not $lanRoute -or $lanRoute.InterfaceIndex -eq $vpnAdapters[0].ifIndex) {
        throw '无法明确选择现场网卡和 Tailscale 网卡，未修改配置。请由家属检查。'
    }
    $lan = Get-NetIPInterface -InterfaceIndex $lanRoute.InterfaceIndex -AddressFamily IPv4
    $vpn = Get-NetIPInterface -InterfaceIndex $vpnAdapters[0].ifIndex -AddressFamily IPv4
    $prefs = (& $tailscale debug prefs) | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0 -or -not ($prefs.PSObject.Properties.Name -contains 'AdvertiseRoutes')) {
        throw '无法读取原 Tailscale 路由，未修改配置。'
    }
    $oldRoutes = @($prefs.AdvertiseRoutes | Where-Object { $_ })
    $route = "$cameraIp/32"
    $routes = (@($oldRoutes + $route) | Select-Object -Unique) -join ','
    Write-Host "现场网卡：$($lan.InterfaceAlias)，原转发状态：$($lan.Forwarding)"
    Write-Host "VPN 网卡：$($vpn.InterfaceAlias)，原转发状态：$($vpn.Forwarding)"
    Write-Host "原发布路由：$($oldRoutes -join ',')"
    Write-Host "将启用这两张网卡的 IPv4 转发，并发布：$routes"
    if ((Read-Host '请确认现场网卡正确。输入 Y 执行，其他输入取消') -ne 'Y') {
        Write-Host '已取消，没有修改配置。'
        exit 0
    }
    Set-NetIPInterface -InterfaceIndex $lan.InterfaceIndex -AddressFamily IPv4 -Forwarding Enabled
    Set-NetIPInterface -InterfaceIndex $vpn.InterfaceIndex -AddressFamily IPv4 -Forwarding Enabled
    & $tailscale set "--advertise-routes=$routes"
    if ($LASTEXITCODE -ne 0) {
        throw '发布路由失败；网卡转发可能已经更改，请按上面原状态检查。'
    }
    Write-Host "本机设置命令已执行。请在 Tailscale 管理页面批准 $route，再从美国测试。"
    Write-Host '命令成功不代表美国已连接；保持此电脑开机联网，并保存上面的原状态。'
} catch {
    Write-Host "未完成：$($_.Exception.Message)" -ForegroundColor Red
    Write-Host '若执行时发生错误，设置可能部分完成；保留窗口文字，由家属检查。'
    exit 1
}
