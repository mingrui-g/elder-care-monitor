# 中国到美国直播验证：步骤目录

已确认：中国临时笔记本和美国当前测试电脑均为 Windows 10/11；后续正式系统仍采用 Ubuntu。先用现有设备验证，当前只到美国 VLC 实时画面，不录视频、算码率或部署 AI。实际连接尚未测试成功。

先完成 [中国本地直播](elder-local-live-view.md)。下面每个大步骤独立一个文件，按顺序打开：

| 步骤 | 谁操作 | 独立说明 |
| --- | --- | --- |
| 00 | 美国用户 | [Windows 测试系统与权限要求](connection/00-windows-requirements.md) |
| 01 | 美国用户 | [安装 VLC 和测试工具](connection/01-us-tools.md) |
| 02 | 家属协助中国端；美国用户 | [两端安装并登录 Tailscale](connection/02-tailscale-login.md) |
| 03 | 家属或熟悉电脑的人在中国端 | [临时网关教程与一键入口](connection/03-china-gateway.md) |
| 04 | 家属，可在美国操作 | [管理页面批准摄像头路由](connection/04-approve-route.md) |
| 05 | 美国用户 | [检查 VPN 与摄像头端口](connection/05-us-network-check.md) |
| 06 | 美国用户；老人配合挥手 | [VLC 播放与成功判断](connection/06-us-vlc.md) |

中国老人只负责开机、Wi-Fi 和配合确认画面。网关配置由家属/熟悉电脑的人完成，中国笔记本保持开机不休眠。无人能完成一次现场配置时，先停在本地直播，不靠美国单方面输入地址继续。

[setup-china-gateway.cmd](../scripts/setup-china-gateway.cmd) 是 Windows 双击入口，须与对应 .ps1 保持同目录；由家属右键以管理员身份运行，先安装登录 Tailscale，再输入真实摄像头 IP并确认。脚本不替代后台批准，未做实际 Windows 网络测试。

未来若采用蒲公英 X1，需换用其客户端及旁路设置并重新测链路；本文只验证当前 Tailscale 路径。旧的 [完整技术说明](rtsp-vpn-test.md) 继续供故障定位，不作为老人操作清单。
