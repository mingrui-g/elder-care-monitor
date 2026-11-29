# 先学会本地看视频：只做前四步

当前边界：找到摄像头与本地凭证、安装 VLC、尝试看直播和查看参数；不开始录两分钟、估算码率或跨境测试。你先理解并练习电脑操作，现场老人只协助必要的设备信息。Windows 安装和地址输入尽量由你或熟悉电脑的人完成。

现场教学使用 [给老人照着做的直播说明](elder-local-live-view.md)，家属先准备实际地址，再按表格一次指导一个动作。

本地直播确认后，新增的 [美国连接验证](us-live-view-test.md) 单独执行，现场网络配置由家属或熟悉电脑的人负责。

## 1. 官方菜单、IP 和密码

“我的 → 工具 → 局域网设备预览 → 开始扫描”确实来自 [萤石官方较早教程](https://www.ezviz.com/cn/news/4152.html)，不是对所有当前 App 版本的保证。找不到时先记 App 名称、版本和可见菜单，不反复要求老人寻找不存在的按钮，也不重置设备。

该教程要求手机与摄像头在同一局域网。你人在美国时，不能靠手机本地扫描找到中国摄像头；App 云直播可看也不代表本地发现可用。

看到的 `192.168.x.x`、`10.x.x.x` 等一般是内网 IP，正确，本轮就使用它。它不是设备序列号或美国能直接访问的公网地址。如果 App 不显示 IP，由能操作现场路由器的人从已连接设备列表查找，不要求老人猜测。

“设备本地用户名和密码”是摄像头的访问凭证。用户名常见为 `admin`；未修改时密码可能是机身标签上写着 Verification Code/验证码的 6 位大写字母。不是短信验证码，也不是萤石账号密码。已修改本地/视频加密密码时可能需当前密码，不能一律用标签原码。

部分 App 版本可在“摄像头设置 → 设备信息/关于 → 设备二维码/验证码”查看；这是 [官方查找说明](https://m-support.ezviz.com/faq/article/Where-to-find-the-EZVIZ-device-verification-code)，但不同版本和权限可能要求验证或没有入口。先记在哪找到，不把密码发到聊天。

## 2. PowerShell 与 VLC 安装

Windows 10/11 自带 Windows PowerShell，可按开始菜单搜索“Windows PowerShell”，本轮不需要装 PowerShell 7。Mac 的“终端”不是 Windows PowerShell，下面安装脚本不适用于 Mac。[微软说明](https://learn.microsoft.com/en-ca/previous-versions/powershell/scripting/windows-powershell/install/windows-powershell-system-requirements?view=powershell-7.3)。

VLC 安装：在仓库页面 Code → Download ZIP，解压后打开 scripts 文件夹，双击 `install-vlc.cmd`。`install-vlc.cmd` 和 `install-vlc.ps1` 要保持在同一目录。下载链接也可用 [仓库 ZIP](https://github.com/mingrui-g/elder-care-monitor/archive/refs/heads/gmr.zip)，私有仓库需要登录你的 GitHub。

脚本找到已装 VLC 就打开；否则从官方地址下载 VLC 3.0.24 的 64 位安装程序，核对官方 SHA256，调用安装程序后打开 VLC。Windows 可能需要你确认安装权限。没有 WinGet 也可用。执行策略设置仅限这次进程，不修改系统的长期策略；受管理电脑仍可能限制执行。

脚本不读取摄像头密码、不配置网络。下载失败时窗口保留错误，备用方式是 [VLC 官方 Windows 下载页](https://www.videolan.org/vlc/download-windows.html)。当前在 Mac 上检查脚本与官方文件信息，尚未在 Windows 执行实际安装，不保证中国现场下载速度。

## 3. 视频地址填在哪里

`rtsp://192.168.1.50:554/ch1/main` 是视频地址，不是 PowerShell 命令。打开 VLC → 媒体 → 打开网络串流，或按 Ctrl+N，把地址粘贴进输入框，点击播放。

其中 `192.168.1.50` 只是示例，要替换成摄像头真实内网 IP；`554` 是常见 RTSP 端口；`/ch1/main` 是其他萤石型号的 [官方常见路径](https://support.ezviz.com/faq/article/How-to-set-up-C6N-TY1-TY2-as-a-webcam)，对你的 4WF 固件尚未确认。不要把示例直接当你的设备地址。

弹出认证框时输入摄像头的本地凭证。没弹框或播放失败先记录错误，不让老人连续试密码、不关闭视频加密。电脑必须在中国摄像头同一局域网，或有另行验证的远程连接；美国现在直接输入这个 IP 通常不能播放。

## 4. 本轮只确认直播和查看信息

直播出现后，请现场人员正常走动，确认画面在更新。VLC“工具 → 编解码器信息”（通常 Ctrl+J）可查看编码、分辨率、帧率；缺失就记未知。到这里停，不录制或计算码率。

你现在可以在自己的电脑先安装、打开 VLC，找到 Ctrl+N 的地址输入框，理解 IP 与密码含义。这可先学会；真正验证中国 C6C 需要现场同网电脑。

回报仅需：你练习电脑的系统、App 名称/版本与菜单、是否找到摄像头 IP、本地凭证来源（不含值）、VLC 是否出现直播及脱敏错误。TRAE 工具失败属于助手执行环境问题，不等于现场操作失败；先确定报错出自哪个工具。
