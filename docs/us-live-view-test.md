# 美国电脑连接中国摄像头：只验证实时画面

当前新增范围：验证美国电脑是否取得中国 C6C 的持续直播；不安装 AI、不录视频或估算码率。中国本地 RTSP 和实际跨境连接尚未确认成功，本文是待执行说明。

已确认美国测试电脑为 Ubuntu/Linux；中国笔记本系统仍需确认，下文现场配置暂按 Windows，若不同则按原 VPN 流程对应系统操作。

先读 [中国现场看直播说明](elder-local-live-view.md)。中国现场 VLC 本地成功后，使用两台现有电脑和 Tailscale 测试；不用先购买路由器。以后改用蒲公英 X1 时，需重新验证该服务，不能沿用 Tailscale 的链路结论。

## 准备与分工

| 谁 | 本轮工作 |
| --- | --- |
| 现场老人 | 保持摄像头和笔记本开机；电脑接家中 Wi-Fi；配合挥手确认画面 |
| 家属或熟悉电脑的人 | 中国笔记本的 VPN 安装/登录、子网路由配置、必要防火墙检查 |
| 美国用户 | 美国 VPN 安装/登录、批准路由、连接测试与 VLC 播放 |

中国笔记本需在摄像头同一局域网，测试期间不合盖休眠。若无人能完成一次现场网关配置，先停在本地成功和安装准备；美国单方面输入地址不能建立这条路径。配置可由家属在获准的远程协助中完成。

准备本地已验证成功的摄像头地址及凭证。下文 `192.168.1.50` 是摄像头示例 IP，必须替换；`china-laptop` 是中国笔记本的示例 Tailscale 名称。摄像头凭证仅在 VLC 本机输入。

## 1. 两端安装、登录 VPN

中国笔记本和美国电脑都从 [Tailscale 官方下载页](https://tailscale.com/download)安装对应系统客户端，登录同一个自有 Tailscale 网络。进入 [Tailscale 管理页面](https://login.tailscale.com/admin/machines)，确认两台电脑在线，并记住中国笔记本的设备名/Tailscale IP。

美国 Ubuntu 按 Ctrl+Alt+T 打开终端，先安装 VLC 和端口测试工具：

```bash
sudo apt update
sudo apt install -y curl netcat-openbsd vlc
```

Tailscale 使用官方安装脚本；先下载到临时文件，由用户查看内容后执行：

```bash
curl -fsSL https://tailscale.com/install.sh -o /tmp/elder-care-install-tailscale.sh
less /tmp/elder-care-install-tailscale.sh
sh /tmp/elder-care-install-tailscale.sh
sudo tailscale up
```

less 中按 q 退出查看。按终端给出的登录地址在浏览器授权，授权链接不发到聊天；完成后执行 tailscale status。安装失败时先记录错误，不继续网络测试。本机工作区是 Mac，未执行以上 Ubuntu 安装命令。

已有 install-vlc.cmd 只安装 VLC，不包含 Tailscale，也不配置摄像头路由。Tailscale 在中国能否登录和持续使用需要实际测试，不能只靠安装完成判断。

## 2. 中国笔记本配置一次摄像头子网路由

此步骤由家属或熟悉电脑的人完成。Windows 在管理员 PowerShell 查看接口名和当前转发状态：

```powershell
Get-NetIPInterface -AddressFamily IPv4 | Select-Object InterfaceAlias, ConnectionState, Forwarding
```

记住原状态，找到 Tailscale 接口与连接家中网络的接口；名称可能不是示例的 Tailscale/Wi-Fi。将以下名称和 IP 替换后执行：

```powershell
Set-NetIPInterface -InterfaceAlias "Tailscale" -AddressFamily IPv4 -Forwarding Enabled
Set-NetIPInterface -InterfaceAlias "Wi-Fi" -AddressFamily IPv4 -Forwarding Enabled
tailscale set --advertise-routes=192.168.1.50/32
```

作用是让这台笔记本把美国发来的访问转给摄像头。没有这一步，两台电脑虽然能通过 VPN 互访，摄像头仍不一定可达。已有其他发布路由时保留原列表，不覆盖。

在美国打开 Tailscale 管理页面，找到中国笔记本 → 路由设置（Edit route settings / Subnet routes），批准该摄像头 `/32` 路由。自定义 ACL/grants 还需允许美国身份访问摄像头 TCP 554。现场防火墙须允许对应转发及返回，不直接关闭防火墙。其他现场系统与细节见 [原 VPN 流程](rtsp-vpn-test.md)。

## 3. 美国电脑确认两层连接

在美国 Ubuntu 终端替换中国笔记本名称和摄像头 IP后执行：

```bash
sudo tailscale set --accept-routes=true
tailscale status
tailscale ping china-laptop
nc -vz -w 5 192.168.1.50 554
```

accept-routes 让 Linux 使用已批准的摄像头子网路由。status 看两台设备在线及 direct/relay；ping 确认美国能到中国笔记本；nc 出现 succeeded 才说明摄像头 RTSP 端口可达。网关 ping 成功而端口失败，先查发布/批准路由、IP 转发、防火墙、ACL 和地址冲突，不改摄像头密码。

若改用 Windows 测试，端口命令为 Test-NetConnection 192.168.1.50 -Port 554。美国 Ubuntu 不需要启用 IP forwarding；转发配置属于中国网关。

## 4. 美国 VLC 播放并确认

打开美国电脑的 VLC → Ctrl+N（或媒体 → 打开网络串流），粘贴中国现场已经成功的 RTSP 地址。使用中国摄像头的内网 IP和原路径，不换成中国笔记本的 Tailscale IP或公网 IP。认证仍用摄像头本地凭证，和 VPN 登录账号不同。

优先 RTSP over TCP。看到房间后请现场老人安全地挥手，确认美国画面出现同样动作。保持播放约 5–10 分钟，记是否冻结/断线；仅看到一张静态房间图不算完成。能播放不代表时延和长期稳定性已满足摔倒监测。

## 只回报这四项

```text
中国本地 VLC：成功 / 未成功
美国 tailscale ping 中国笔记本：成功 / 失败；direct / relay / 未知
美国 nc 到摄像头 TCP 554：succeeded / refused / timeout
美国 VLC：有实时画面 / 无画面；5–10 分钟是否冻结或断线
```

错误只给脱敏文字，不发送密码或 VPN 授权链接。成功说明这次测试路径可取得视频；临时中国笔记本关闭、休眠或 VPN 中断时，美国画面也会中断。
