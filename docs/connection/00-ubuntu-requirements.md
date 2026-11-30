# 00 美国 Ubuntu 的要求

此页保留供后续 Ubuntu 正式系统参考。当前美国测试改用 Windows，请从 [Windows 测试要求](00-windows-requirements.md) 开始，不按本页安装或改系统。

以下是后续 Ubuntu 的基础视频连接条件，不代表完整 AI 部署要求。推荐 Ubuntu 22.04 LTS 或 24.04 LTS 桌面版；正式新安装优先 24.04。完整系统配置见部署文档。

| 要求 | 原因 |
| --- | --- |
| 有图形桌面和显示器/远程桌面 | 本轮用 VLC 窗口看真实画面；无桌面的服务器可测网络，但不能按本流程直接看 VLC 窗口 |
| 能使用 sudo，知道 Ubuntu 登录密码 | apt 安装软件和运行 Tailscale |
| apt 能访问软件源，能访问 Tailscale 官方安装/登录服务 | 安装及授权；实际网络可用性需测试 |
| Linux 内核提供 TUN，正常运行 systemd 服务 | 标准 Ubuntu 通常已有；容器/受限虚拟环境需单独确认 |
| 电脑能持续联网，测试期间不休眠 | 维持直播 |

本轮不需要 NVIDIA 驱动、CUDA、Ollama 或 OpenClaw；RTX 2070 Super 也不是连视频的前提。这里不规定 GPU/内存最低值，以实际 VLC 解码流畅度为准。建议先用现有机器。

确认系统可打开终端（Ctrl+Alt+T），可在“设置 → 关于”查看 Ubuntu 版本。 sudo 要求密码时输入不显示字符是正常的。若没有 sudo 权限，请管理员安装，不改系统策略绕过。

正式系统见 [部署文档](../deployment.md)。当前 Windows 测试见 [连接目录](../us-live-view-test.md)。
