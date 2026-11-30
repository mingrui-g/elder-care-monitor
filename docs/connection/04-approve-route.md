# 04 家属批准摄像头路由

**由家属在浏览器操作，美国也能做。先完成 03。**

1. 打开 [Tailscale 设备管理页面](https://login.tailscale.com/admin/machines)。
2. 找到 **中国电脑**，点击该行 **“…”菜单**，选择 **Edit route settings / 路由设置**。
3. 找到 03 显示的 **摄像头 IP/32**，批准/启用这条路由并保存。

**成功标志：这条摄像头路由已批准。找不到时，先检查 03 是否成功发布，以及是否选中了中国电脑。**

无需开启 Exit node。若家属修改过 Tailscale 访问规则，还需确认美国电脑有权限访问摄像头 TCP 554。

下一步：[05 美国检查连接](05-us-network-check.md)。[目录](../us-live-view-test.md)。
