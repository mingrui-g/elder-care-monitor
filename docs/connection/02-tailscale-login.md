# 02 两端安装并登录 Tailscale

前提：中国本地 VLC 已取得真实摄像头直播。现场老人只配合开机和 Wi-Fi；安装与账号授权由家属或熟悉电脑的人完成。两台电脑加入同一个自有 Tailscale 网络。

## 中国与美国 Windows 10/11

两台电脑分别打开 [官方 Windows 下载](https://tailscale.com/download/windows)，下载并运行安装程序，打开 Tailscale 完成浏览器登录。使用家属自己的同一个组网账号，不用摄像头密码。安装好后由家属确认两台设备在线。已有 install-vlc.cmd 不会安装 Tailscale。

安装后新打开 PowerShell 供后续测试；如果提示找不到 tailscale 命令，先确认已安装并重新打开窗口。授权地址不发到聊天。安装或登录失败先停止。正式 Ubuntu 的安装见 [部署文档](../deployment.md)，当前不执行 Linux 命令。

在 [管理页面](https://login.tailscale.com/admin/machines)看到两台电脑在线，记下中国笔记本的设备名或 Tailscale IP。在线只说明设备加入网络，不代表摄像头可达；中国现场登录、直连/中继的可用性仍需测试。

下一步：[03 中国临时网关设置](03-china-gateway.md)。[连接目录](../us-live-view-test.md)。
