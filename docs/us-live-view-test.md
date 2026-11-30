# 中国到美国直播验证：步骤目录

**中国、美国测试电脑都用 Windows 10/11。目标：美国 VLC 看见实时画面。正式部署后续再用 Ubuntu。**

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

**现场老人只配合开机、Wi-Fi 和挥手。02 的安装/登录、03 的网关配置由家属协助。** 中国电脑测试期间不休眠。

每页只按当前操作和成功标志推进；失败时保留错误文字。脚本及说明已做静态检查，Windows 实机网络和中美连接尚未验证；未来换用蒲公英时需要重新测试。
