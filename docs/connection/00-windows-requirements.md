# 00 美国 Windows 测试电脑的要求

当前中国与美国连接验证都使用 Windows 10/11。正式监控系统仍采用 Ubuntu，系统准备好后再按 [正式部署文档](../deployment.md) 操作，本轮不重装系统。

- 普通 64 位 Windows 10/11，能打开图形界面并安装 VLC、Tailscale。
- 安装软件时可能需要管理员确认；受管理电脑由管理员协助，不修改管理策略绕过。
- 测试电脑能联网，测试期间不休眠。
- Windows 自带 PowerShell；美国端网络检查用普通 PowerShell，不需要额外安装 PowerShell 7。

本轮只测视频连接，不需要 CUDA、Ollama 或 GPU 推理。中国的 setup-china-gateway 脚本只在中国笔记本运行，美国电脑不需要充当网关。

下一步：[01 安装 VLC 和测试工具](01-us-tools.md)。[连接目录](../us-live-view-test.md)。
