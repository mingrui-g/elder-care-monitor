# 05 美国 Ubuntu 检查两层连接

先完成 [路由批准](04-approve-route.md)。美国终端一条一条执行，替换示例设备名和 IP：

```bash
sudo tailscale set --accept-routes=true
tailscale status
tailscale ping china-laptop
nc -vz -w 5 192.168.1.50 554
```

| 命令 | 结果代表什么 |
| --- | --- |
| accept-routes | 让 Ubuntu 接受已批准的摄像头路由；不需要给美国电脑开启 IP 转发 |
| status | 看两台设备在线与 direct/relay 路径 |
| ping 中国笔记本 | 确认 VPN 能到中国网关；不对摄像头执行 tailscale ping |
| nc 摄像头 TCP 554 | succeeded 表示端口可达；仍需 VLC 确认真实画面 |

网关通、摄像头不通时，查中国笔记本的发布/转发、批准、ACL、防火墙和地址冲突。美国本地也存在相同内网地址时，不能把访问本地设备误当中国摄像头连通。

下一步：[06 美国 VLC 播放验证](06-us-vlc.md)。[连接目录](../us-live-view-test.md)。
