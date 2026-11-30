# 01 美国 Windows 安装 VLC 和准备测试工具

由美国用户操作。先满足 [Windows 要求](00-windows-requirements.md)。正式 Ubuntu 安装另见部署文档。

1. 登录你的 GitHub，[下载仓库 ZIP](https://github.com/mingrui-g/elder-care-monitor/archive/refs/heads/gmr.zip)，解压后进入 scripts 文件夹。
2. 双击 install-vlc.cmd；与 install-vlc.ps1 保持同目录。Windows 如询问安装权限，确认后等待。
3. 脚本从 VideoLAN 官方下载、校验并安装 VLC；已有 VLC 则打开。该脚本未在目标 Windows 实测安装，报错时保留窗口文字。也可用 [VLC 官方 Windows 下载](https://www.videolan.org/vlc/download-windows.html)。
4. 打开 VLC，看到播放器窗口即可；现在没有摄像头画面正常。
5. 开始菜单搜索并打开 Windows PowerShell。端口测试 Test-NetConnection 已内置，不安装 curl、netcat 或 PowerShell 7。

本页只安装/准备软件，不在美国运行 setup-china-gateway.cmd。Tailscale 安装在下一步进行。

下一步：[02 两端安装和登录 Tailscale](02-tailscale-login.md)。[连接目录](../us-live-view-test.md)。
