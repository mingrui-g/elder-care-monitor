# 02 两台电脑安装并登录 Tailscale

**Tailscale 用来连接中国和美国电脑。两台电脑都要安装，都登录同一个家属账号。**

在中国、美国电脑上分别做一次：

1. 打开 [Tailscale 官方下载](https://tailscale.com/download/windows)，下载安装程序，运行并完成安装。
2. 从 Windows 开始菜单搜索 **Tailscale** 并打开。它通常在任务栏右下角运行，不一定弹出大窗口。
3. 点任务栏右下角 **“显示隐藏图标”箭头**，找到 Tailscale 图标，右键选择 **Log in / 登录**。已登录时不用再登录。
4. 浏览器打开后，用家属自己的账号登录并确认授权。**不要输入摄像头密码。**

家属打开 [设备管理页面](https://login.tailscale.com/admin/machines)，确认两台电脑在线，记下中国电脑的 **Name（设备名）**，第 05 步要用。

**成功标志：管理页面里，中国和美国电脑都在线。此时还没有配置摄像头访问。**

看不到 Tailscale 图标或无法登录时，先停止并告诉家属。`install-vlc.cmd` 只安装 VLC，不安装 Tailscale。

下一步：[03 中国电脑设置网关](03-china-gateway.md)。[目录](../us-live-view-test.md)。
