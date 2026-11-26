# C6C 本地 RTSP 与中美 VPN 测试流程

更新：2026-11-25。设备为中国现场 C6C（4WF，4mm），目标分析电脑在美国。当前尚未读取设备、验证该固件 RTSP 或执行任何现场/VPN 测试。以下流程用于逐项验证，地址、接口名和密码需按现场替换。

当前先明确 [视频格式与跨境传输](architecture.md)，用临时现场设备验证后再决定网关。下文购买型号是备选，不是确定采购；Tailscale 和蒲公英也需分别实测，不直接互换配置。

需要直接测视频参数、延迟、证据质量和断网录像时，按 [三项现场操作与结果表](three-item-field-test.md) 执行；本页主要提供连接与路由配置细节。

## 1. 测试顺序与准备

先在中国同一局域网证明摄像头能输出 RTSP，再建立 VPN，最后从美国取同一条流。整个测试不需要 AppKey、Secret 或萤石开放平台标准直播服务。

```mermaid
flowchart LR
    CAM[中国 C6C] --> LAN[中国局域网]
    LAN --> LOCAL[VLC：先验证本地直播]
    LAN --> GW[现场电脑 / NAS / 软路由：VPN 子网路由]
    GW --> VPN[加密 VPN]
    VPN --> US[美国电脑：VLC / ffmpeg]
```

需要：

- 中国现场有人能操作手机 App，并能使用连入同一局域网的电脑。第一步普通 Windows 笔记本即可，不需要 GPU。
- 设备本地访问用户名/密码；保存在现场，不发到聊天或 GitHub。
- 美国电脑；在其现有 Windows 上也可先用 VLC 验证，暂时不用重装系统或安装 AI 模型。
- VPN 测试时，现场有能运行 VPN 子网路由的电脑、NAS 或软路由，且测试期间持续开机。只有普通路由器和摄像头时，要借用电脑或确认路由器支持合适的 VPN 功能。

本流程选 Tailscale 作为第一候选，因为可从两侧主动建立连接，不必先具备公网 IP。其在中国现场的登录、直连/中继与持续传输能力必须实测；不能承诺中美直连或稳定带宽。

用户已确认可以安排现场笔记本和路由器测试。笔记本是测试设备，不是长期必须保留的硬件。

### 长期是否需要现场电脑

| 现场方案 | 能完成什么 | 适用条件 |
| --- | --- | --- |
| 支持 VPN 子网路由的现有路由器 | 摄像头视频经 VPN 送往美国电脑 | 该完整型号/固件支持远端访问 LAN，吞吐和持续连接实测通过 |
| 普通路由器旁增加小型 VPN 网关 | 同上，无需替换原网络或常开笔记本 | 小网关能访问摄像头 LAN 并长期运行；不是要求摄像头安装 VPN |
| NAS 或低功耗主机 | VPN 转发，按软件和磁盘能力增加本地连续录像 | 有足够存储与可用的本地 RTSP |
| 具备现场推理能力的主机/设备 | 进一步支持跨境断网时的本地异常检测 | 需另测检测性能，并配置现场响应或独立通知路径 |

“能连商业 VPN/让设备出国上网”不等于“能给美国电脑发布摄像头的子网路由”。需确认 Tailscale advertise-routes 等功能，或等效的 WireGuard/其他 VPN 路由配置。

第一步先借笔记本验证；随后按现有路由器品牌、型号、固件选长期网关，不提前要求购置电脑或更换路由器。具备 VPN 的路由器只解决通信；一般不能因此保证录像存储或本地 AI 检测。

### 可购买的候选：GL.iNet GL-MT3000

选型核查日期：2026-11-25。现场现有路由器大概是普通 TP-Link，完整型号未知。优先考虑 GL.iNet GL-MT3000（Beryl AX）作为独立小网关；无需先替换原路由器。

国内官方 Tailscale 文档明确以 MT3000 演示“允许远程访问 WAN”和“允许远程访问 LAN”。国内京东/天猫渠道有该型号上架，但搜索上架记录不能保证当前收货地址库存、到手价格或固件权益。

- [国内官方产品页](https://www.gl-inet.cn/products/gl-mt3000/)。
- [国内官方 Tailscale 设置](https://docs.gl-inet.cn/router/4/features/tailscale/)。
- [官方产品页链接的天猫商品](https://detail.tmall.com/item.htm?id=696598812433)与[京东店铺入口](https://mall.jd.com/index-1000600414.html)：进入后核对当前型号、版本和收货地区。
- [京东 MT3000 商品搜索](https://search.jd.com/Search?keyword=GL.iNet%20GL-MT3000)：优先核实品牌官方/自营渠道和完整型号。

购买版本必须核对：官方产品页说明 CN 版与海外版功能有差异，CN 版不支持切换海外版。让销售确认所售版本的当前官方固件有 Tailscale，并能启用远程 LAN/WAN 访问；不把海外教程等同于任意国内 SKU 保证。选择含合适电源的套装。官方 Tailscale 集成功能仍标为测试阶段，购买后执行本文验收。

可把以下需求发给销售确认：

> 我需要 GL-MT3000 在中国长期运行 Tailscale 子网路由，让美国电脑访问摄像头 RTSP。请确认所售 CN/海外版本、当前固件，以及是否有“允许远程访问 WAN”和“允许远程访问 LAN”。摄像头可能仍连接原 TP-Link，需要访问 MT3000 WAN 侧局域网资源。请说明是否需额外订阅或插件。

两种接法决定应该发布哪侧路由：

| 接法 | 开启的访问侧 | 说明 |
| --- | --- | --- |
| TP-Link LAN 网口接 MT3000 WAN；摄像头仍在 TP-Link Wi-Fi | 远程访问 WAN | 摄像头处于 MT3000 上游局域网，保留原摄像头联网方式 |
| TP-Link LAN 网口接 MT3000 WAN；摄像头改接 MT3000 Wi-Fi/LAN | 远程访问 LAN | 摄像头处于 MT3000 自己的局域网，需要现场重新配置网络 |

优先用第一种验证，按官方 WAN 访问说明发布/批准实际摄像头所在的路由。不要把“摄像头在家里”误理解成它一定在 MT3000 的 LAN 侧；不要默认两侧都开放。不同固件 GUI 可能发布整个网段，先查看实际发布范围，再按本项目的摄像头访问需求限制授权。

如 MT3000 默认 LAN 网段与 TP-Link 上游相同，先改成不冲突的网段，再测试。启用 Tailscale 后仍需在管理页面批准对应路由，并由美国 Linux 客户端接受子网路由。只让路由器在线还不够。

GL-MT2500/MT2500A（Brume 2）是有线网关备选，官方支持列表也列出 Tailscale；它没有 Wi-Fi，更适合固定网线旁挂，所售版本/固件同样需要确认。当前以 MT3000 为首选，便于必要时提供独立摄像头 Wi-Fi。

路由器购买并不证明 C6C 已支持 RTSP，也不保证跨境可直连或录像连续。先借笔记本验证本地 RTSP，网关到货后再测试重启恢复、持续取流和中继性能。路由器只承担通信，不替代现场录像/推理主机。

### 200 元以内、图形配置的候选：蒲公英 X1

用户补充预算为 200 元以内，优先配置简单。该条件下，优先考虑贝锐蒲公英 X1 旁路组网盒子。国内电商搜索上架参考价约 117 元，属于百元档；不是已确认的当前订单报价。购买时核对完整型号、含电源套装、实际价格与退换条件。

- [官方 X1 产品说明](https://pgy.oray.com/router/x1.html)及[官方商城商品](https://store.oray.com/product/430019.html)。
- [官方旁路路由操作说明](https://service.oray.com/question/56461.html)。
- [官方组网套餐](https://pgy.oray.com/price/)及[Linux 客户端说明](https://service.oray.com/question/24137.html)。

X1 使用蒲公英组网服务，不运行本流程的 Tailscale 配置。美国电脑改装蒲公英客户端；摄像头 RTSP、VLC、录像和 AI 处理保持同样的验证目标。官方有 Windows/Linux 客户端，目标 Ubuntu 版本兼容和开机运行仍需实测。

接线为 TP-Link LAN 网口接 X1 网口，C6C 继续连接原 TP-Link。通过网页/App 绑定 X1、创建组网并加入美国电脑客户端、配置 X1 到摄像头所在网段的旁路路由。需要这几项图形配置，不能承诺只插电或点击一次就自动完成。

官方当前套餐页的体验版为 0 元/年、3 个体验授权，P2P 直连不限流量/不限速，转发模式不限流量但共享带宽。这是服务说明，不是中美链路吞吐承诺；体验版明确用于测试。不能套用旧文章中固定的 1 Mbps 中继限制，也不能把免费共享带宽当长期保证。

先验证账号能使用免费体验权益和旁路路由，再在美国实际测试 RTSP 连续取流。没有达标就评估所需套餐、每成员费用、可用线路和长期总价，或换用其他 VPN 网关；不提前购买年费。部分付费方案按授权成员计费，不能把页面的每个成员价格误当全网总价。

保留当前加密传输，并按版本确认其开启状态；硬件页中的非加密 P2P 性能不能当实际加密跨境吞吐。RTSP 不暴露到公网，不使用花生壳端口映射替代本次旁路组网。

该预算下不推荐为了 Tailscale 买 GL-SFT1200 或旧 GL-MT300N-V2：前者官方支持答复说明不提供官方 Tailscale，后者在官方不支持列表。手动安装并非本项目的简单图形配置方案。[SFT1200 官方答复](https://forum.gl-inet.com/t/how-to-use-tailscale-vpn-only-on-main-wifi-not-guest-gl-sft1200/66062/2)、[GL.iNet Tailscale 支持列表](https://docs.gl-inet.com/router/en/4/interface_guide/tailscale/)。

本文所有 `192.168.1.50` 都是摄像头示例地址，必须替换为真实值；`china-gateway` 是现场 VPN 设备示例名。不要直接照抄示例 IP。

## 2. 中国现场：找到摄像头和本地设置

1. 摄像头保持上电联网，手机连接摄像头所在 Wi-Fi；不要使用手机蜂窝网络。电脑接同一 LAN，有线和 Wi-Fi 可以不同，但不能是隔离的访客网络。
2. 在萤石云视频 App 查找“我的 → 工具 → 局域网设备预览 → 开始扫描”。官方资料确认有该入口；不同 App 版本菜单可能不同。Android/iOS 提示时允许局域网发现权限。
3. 选择扫描到的 C6C，记录设备 IP、固件和型号。如果没显示 IP，在路由器 DHCP/已连接设备列表查找该摄像头，用 App 内设备信息/MAC 对照，不靠名称猜。
4. 在局域网设备的齿轮/更多设置中寻找“本地服务设置/本地服务开关/RTSP”，如提供则启用。这里是需要现场验证的候选菜单，不保证 4WF 固件一定存在。
5. 找不到 RTSP 开关时，先保留当前配置，仍可测试端口，因为旧固件可能默认开放。若端口关闭且没有设置入口，联系官方确认该完整型号、固件的 RTSP 支持与准确流地址。

发现失败先检查手机权限、Wi-Fi 访客隔离、设备是否在线及网段。不重置、不解绑、不刷第三方固件，也不把关闭云视频加密作为本步骤的默认操作。

本地密码不等于萤石账号登录密码。部分型号默认用户名为 `admin`、密码为标签上的设备验证码；如已设置本地/视频加密密码，可能需要使用当前密码。以设备实际配置为准。

测试成功后建议在路由器做 DHCP 地址保留，让摄像头继续使用同一个 IP。不要在不掌握网关和 DHCP 范围时直接给摄像头写死静态 IP。

## 3. 中国现场：验证 RTSP 端口

在现场 Windows 电脑打开 PowerShell，将 IP 替换为真实地址：

```powershell
Test-NetConnection 192.168.1.50 -Port 554
```

Ubuntu/Linux 或 macOS 可使用：

```bash
nc -vz -w 5 192.168.1.50 554
```

结果判定：

- `TcpTestSucceeded: True` / `succeeded`：554 TCP 能连接，继续 VLC。仅开放端口还不能证明已取得视频。
- `refused`：目标可达但该端口未监听，优先查 RTSP 开关、实际端口与型号支持。
- `timeout`：检查 IP、同一 LAN、设备在线、访客隔离和防火墙，不能据此直接认定摄像头不支持。

摄像头可能不响应 ping，因此 ping 失败不能替代 TCP 554 测试。若官方确认使用其他端口，则用确认的端口重测。

## 4. 中国现场：VLC 看到实时画面

1. 从 [VideoLAN 官方网站](https://www.videolan.org/vlc/)安装 VLC。
2. 打开“媒体 → 打开网络串流”（Windows/Linux 通常 Ctrl+N），先输入不含密码的候选地址：

```text
rtsp://192.168.1.50:554/ch1/main
```

3. 如果弹出认证框，在本机输入实际本地用户名和密码。官方给其他萤石型号的示例为 `admin` 与设备验证码，但尚未确认本款地址。
4. 如果 VLC 没弹出认证框，只在本机尝试带用户名/密码的完整地址：`rtsp://用户名:密码@摄像头IP:554/ch1/main`。不要保存到播放列表、截图或发送给别人；密码中 `@`、`:`、`#` 等字符需要 URL 编码。
5. 优先使用 RTSP over TCP。在“显示更多选项/编辑选项”可用时加入 `:rtsp-tcp`，或在高级输入/编解码器设置中查找对应 TCP 选项。不同 VLC 版本菜单有差异。
6. 连续播放 5–10 分钟，请现场人员做可识别的动作，确认画面持续更新，不是静态截图或回放。先测试一条流，不同时大量打开 App、VLC 和其他客户端。

`/ch1/main` 是官方在 C6N/TY1/TY2 上给出的常见地址，本款仅作为候选。失败时先看是认证失败、地址不存在，还是不能解码。只有路径类错误时才尝试常见海康体系候选 `/Streaming/Channels/101`，仍不保证本款适用。不要把第三方地址列表视为本型号支持证明。

主流成功后再尝试子流 `/ch1/sub` 或厂商确认的子码流地址。主流成功、子流失败不等于 RTSP 不可用；不能直接假定子流名称、编码、帧率或分辨率。

本地阶段通过标准：真实现场动作出现在 VLC，连续更新至少 5–10 分钟，记录实际端口、成功路径、分辨率/编码、是否 TCP、冻结情况。密码不写进记录。

如果本地直播没通过，先停在这里定位；VPN 不会修复 RTSP 开关、密码或视频路径错误。

## 5. 配置中国现场 VPN 网关

摄像头不能安装 Tailscale，需要现场设备为它提供“子网路由”。以下对一台新测试网关发布单个摄像头 `/32` 路由，避免不必要地共享整个局域网。

已有 Tailscale 设备的设置先记录；`--advertise-routes` 会设定路由列表，已有其他路由时要保留原列表，不直接覆盖。现有 NAS/软路由按该平台官方子网路由教程操作，不照抄 Linux 主机命令。

### 5.1 两端安装并登录

按 [Tailscale 官方下载](https://tailscale.com/download)为现场电脑及美国电脑安装，登录同一个自有 tailnet，或使用明确授权的同一网络。首次授权完成后，在管理页面确认两台电脑在线。

Linux 上的官方流程通常需要：

```bash
sudo tailscale up
tailscale status
```

登录时使用官方提供的浏览器授权流程，不分享登录授权链接或 auth key。此时两台 VPN 电脑互通还不代表能访问摄像头。

### 5.2 现场网关是 Ubuntu/Linux

记录当前转发状态：

```bash
sysctl net.ipv4.ip_forward
```

仅在这台用作网关的中国主机启用 IPv4 转发；本例摄像头是 IPv4，不需要为其发布 IPv6 网段：

```bash
sudo sysctl -w net.ipv4.ip_forward=1
sudo tailscale set --advertise-routes=192.168.1.50/32
```

第一条为临时设置，重启后可能恢复。测试通过、确定长期网关后，再检查现有 sysctl 配置并持久化，不覆盖已有文件：

```bash
printf '%s\n' 'net.ipv4.ip_forward = 1' | sudo tee /etc/sysctl.d/90-elder-care-forward.conf
sudo sysctl -p /etc/sysctl.d/90-elder-care-forward.conf
```

上面的新文件名也须确认没有被其他用途使用。保持默认子网 SNAT，通常无需改摄像头默认网关或添加回程路由。

如果网关启用了 UFW/其他防火墙，检查转发规则是否允许 Tailscale 到摄像头 TCP 554，以及返回流量。仅为该目的添加所需规则，不直接关闭防火墙。

### 5.3 现场网关是 Windows

可用于临时测试。在管理员 PowerShell 查看 IPv4 接口名和当前 Forwarding 状态：

```powershell
Get-NetIPInterface -AddressFamily IPv4 | Select-Object InterfaceAlias, ConnectionState, Forwarding
```

选择实际 Tailscale 接口及连入摄像头 LAN 的接口，例如 `Tailscale` 和 `Wi-Fi`。将名称替换为列表中的真实值；修改前记录原状态：

```powershell
Set-NetIPInterface -InterfaceAlias "Tailscale" -AddressFamily IPv4 -Forwarding Enabled
Set-NetIPInterface -InterfaceAlias "Wi-Fi" -AddressFamily IPv4 -Forwarding Enabled
tailscale set --advertise-routes=192.168.1.50/32
```

检查两接口状态与防火墙转发条件。Windows 不同版本的路由/防火墙行为需实测；不以命令无报错替代实际取流。重启和退出登录后重新测试，笔记本合盖休眠会中断路径。长期无人值守网关优先选择可持续运行的 Linux/NAS/软路由。

### 5.4 在 Tailscale 管理页面批准路由

1. 打开管理页面的设备列表，找到中国现场网关。
2. 查找路由设置，例如 Edit route settings / Subnet routes。
3. 批准本摄像头的 `192.168.1.50/32`，确认路由启用。
4. 若 tailnet 使用自定义 ACL/grants，确认美国电脑身份到摄像头 TCP 554 被允许。路由批准和访问授权是两个条件。

无需开启 exit node，也无需把美国电脑全部上网流量导向中国。不将路由器公网 554 端口映射到摄像头。

## 6. 美国电脑：验证 VPN 与摄像头路径

Ubuntu/Linux 客户端明确接受子网路由：

```bash
sudo tailscale set --accept-routes=true
tailscale status
tailscale ping china-gateway
nc -vz -w 5 192.168.1.50 554
```

其中 `china-gateway` 替换为管理页面的中国网关设备名或 Tailscale IP。不要用 `tailscale ping` 摄像头，因为摄像头不是 Tailscale 节点。

美国 Windows 客户端通常自动接受已批准子网路由，用 PowerShell 检查：

```powershell
tailscale status
tailscale ping china-gateway
Test-NetConnection 192.168.1.50 -Port 554
```

若美国本地网段也使用 `192.168.1.x`，单设备 `/32` 通常比整个 `/24` 更具体，但仍需检查是否误连美国本地同 IP 设备。美国电脑自身恰好占用相同 IP、其他 VPN 或已有更具体路由时可能冲突。Linux 可查看：

```bash
ip route get 192.168.1.50
ip rule
ip route show table 52
```

将结果结合 Tailscale 状态与实际摄像头画面判断，不机械要求某一种 route 输出。严重地址冲突时调整现场地址/网段或另行设计映射，先定位再改路由。

`tailscale ping` 网关成功、摄像头 554 失败时：从网关本地再测摄像头端口，并检查 `/32` 是否批准、Linux 是否接受路由、网关转发和防火墙、ACL。不要把“网关在线”当成摄像头已可达。

## 7. 美国电脑：播放同一 RTSP 地址

在 VLC 中输入中国现场已经验证成功的地址，仍然用摄像头局域网 IP；不换成中国公网 IP或网关的 Tailscale IP。

使用 TCP，按现场同一用户名/密码认证。连续播放至少 10 分钟，确认实际场景正确。然后用媒体工具做 60 秒录像，验证 AI 程序将使用的取流路径。

Ubuntu 上先确认 ffmpeg。以下 Bash 命令用隐藏输入接收完整 RTSP URL，避免把真实密码直接写进命令历史；子进程参数仍可能被本机其他有权限的用户看见，故仅在可信主机执行：

```bash
ffmpeg -version
umask 077
mkdir -p runtime/rtsp-test
read -r -s -p '完整 RTSP URL（不会回显）: ' RTSP_URL
printf '\n'
ffmpeg -hide_banner -loglevel error -rtsp_transport tcp -i "$RTSP_URL" -t 60 -map 0:v:0 -an -c:v copy -n runtime/rtsp-test/sample.mkv
unset RTSP_URL
ffprobe -v error -show_entries format=duration,size -of default=noprint_wrappers=1 runtime/rtsp-test/sample.mkv
```

命令保留原压缩视频而不转码，暂不采集音频。打开生成的 MKV 核查能播放、时间约 60 秒且画面连续；文件存在和时长正常也不能单独证明没有冻结。再次执行前换新文件名，`-n` 会阻止覆盖已有录像。

ffmpeg 错误可能包含真实 URL，分享错误前删除用户名、密码与地址。不要上传样本到 GitHub。终端里的 `RTSP_URL` 删除后不代表媒体客户端的历史记录也已删除。

## 8. 跨境稳定性与验收记录

先测 10 分钟功能，再测至少 30–60 分钟连续取流；有现场协助时覆盖中国白天和夜间的不同时段。视频取流保持运行，另看 Tailscale 状态：

```bash
tailscale ping china-gateway
tailscale status
tailscale netcheck
```

初始可能先中继再转直连，不根据第一次 ping 就判断最终路径。`direct` 表示端点直接建立连接；`relay` / DERP 或 peer relay 表示有中继。中继不是萤石转发，但可能增加延迟并限制吞吐，其服务规则另核查。

测试记录至少包含：

| 项目 | 记录 |
| --- | --- |
| 本地 RTSP | 端口、路径、编码、分辨率、TCP、持续更新情况 |
| VPN | 两端类型、网关、摄像头路由、direct/relay、RTT |
| 跨境视频 | 实际动作到画面显示的延迟、冻结次数/时长、掉线和恢复 |
| 流量 | 实测码率、主/子流、并发观看是否影响 |
| 录像 | 开始/结束、覆盖范围、缺失/损坏、能否实际播放 |
| 重启 | 摄像头重启后 IP 和 RTSP、网关重启后转发与路由 |

视频延迟不能用 ping RTT 代替。由现场做有标记的动作，并通过同步计时或可复核的视频对照估计延迟，注明时钟误差和播放器缓冲。对护理记录和疑似紧急告警分别定义可接受延迟。

短测通过说明取流路径可行，不证明能长期可靠监测摔倒。记录凭证/节点授权有效期、现场电源、休眠及网络中断；断网期间美国 AI 无法分析实时视频。持续证据仍建议现场 SD/NAS 备份。

## 9. 快速故障定位与结束测试

| 现象 | 优先定位 |
| --- | --- |
| App 云预览正常，本地发现不到设备 | 手机 LAN 权限、访客网络隔离、IP 和设备本地服务 |
| 554 拒绝连接 | RTSP 未开启、实际端口、型号/固件支持 |
| 554 通但 401/认证失败 | 本地用户名和当前本地密码，不是 App 登录密码 |
| 认证通过但 404/路径错误 | 使用厂商确认的流路径，主/子流区别 |
| VLC 有连接但黑屏/花屏 | TCP、编码/解码、播放日志、并发限制；不要直接判断 RTSP 不支持 |
| 中国 VLC 正常，美国到网关也正常，但摄像头失败 | 子网批准、accept-routes、IP 转发、SNAT、ACL/防火墙、地址冲突 |
| 美国直播卡顿 | 中继路径、上行、跨境链路、主流码率、客户端缓冲；试已验证子流 |
| 网关睡眠/重启后失效 | 电源设置、VPN 启动、转发持久化和授权到期 |

结束临时测试时关闭播放和录像；若不继续使用子网路由，取消本摄像头路由批准并移除对应发布项。已有其他路由必须保留。将修改过的 IP forwarding 恢复到记录的原状态，仅移除本次新建的持久化文件。保留脱敏测试结论，按用户选择保留或删除本地样本。

## 10. 官方参考与证据边界

- [萤石局域网预览操作](https://www.ezviz.com/cn/news/4152.html)：确认本地发现入口，不能单独证明 RTSP 支持。
- [官方 RTSP 示例](https://support.ezviz.com/faq/article/How-to-set-up-C6N-TY1-TY2-as-a-webcam)：适用 C6N/TY1/TY2，本型号地址待现场验证。
- [VideoLAN RTSP/TCP 选项](https://wiki.videolan.org/Documentation:Modules/live/)。
- [Tailscale 子网路由](https://tailscale.com/docs/features/subnet-routers)：路由发布、批准、客户端接受、SNAT 和授权。
- [Tailscale 连接路径](https://tailscale.com/docs/reference/ping-types)：直连和中继的观察方法。
- [Windows Set-NetIPInterface](https://learn.microsoft.com/en-us/powershell/module/nettcpip/set-netipinterface)：接口转发设置。本文未在现场 Windows 上执行验证。
