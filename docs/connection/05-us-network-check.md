# 05 美国电脑检查连接

**先完成 04。操作电脑：美国 Windows 电脑。**

开始菜单搜索 **Windows PowerShell** 并打开。

**先替换示例再执行：** `china-laptop` 换成 02 记下的中国电脑 Name；`192.168.1.50` 换成真实摄像头 IP。然后逐条执行：

```powershell
tailscale status
tailscale ping china-laptop
Test-NetConnection 192.168.1.50 -Port 554
```

| 看哪里 | 成功标志 |
| --- | --- |
| 第一条的设备列表 | 中国电脑在线 |
| 第二条的结果 | 收到中国电脑的 `pong` 回复 |
| 第三条的结果 | **`TcpTestSucceeded : True`**；不是看 `PingSucceeded` |

找不到 tailscale 命令时，确认安装后重新打开 PowerShell。第二条通、第三条不通时，由家属检查 03/04、转发或访问权限；停止在这里，不改摄像头密码。

下一步：[06 美国 VLC 看直播](06-us-vlc.md)。[目录](../us-live-view-test.md)。
