# 01 美国 Ubuntu 安装 VLC 和测试工具

由美国用户操作。先满足 [Ubuntu 要求](00-ubuntu-requirements.md)。本页只安装 VLC、curl 和 TCP 端口测试工具。

按 Ctrl+Alt+T 打开终端，一条一条执行：

```bash
sudo apt update
sudo apt install -y curl netcat-openbsd vlc
```

第一条刷新软件列表，第二条安装软件；已安装时 apt 按当前状态处理。输入 sudo 密码时不回显。任一步报错先停下并记录文字，不继续复制命令。

从应用菜单找到并打开 VLC，看到播放器窗口即可；现在没有摄像头画面是正常的。本机工作区是 Mac，以上 Ubuntu 安装尚未在美国目标机执行。

下一步：[02 两端安装和登录 Tailscale](02-tailscale-login.md)。[连接目录](../us-live-view-test.md)。
