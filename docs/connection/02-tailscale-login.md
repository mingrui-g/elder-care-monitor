# 02 两端安装并登录 Tailscale

前提：中国本地 VLC 已取得真实摄像头直播。现场老人只配合开机和 Wi-Fi；安装与账号授权由家属或熟悉电脑的人完成。两台电脑加入同一个自有 Tailscale 网络。

## 中国 Windows 10/11

打开 [官方 Windows 下载](https://tailscale.com/download/windows)，下载并运行安装程序，打开 Tailscale 完成浏览器登录。使用家属自己的组网账号，不用摄像头密码。安装好后由家属确认设备在线。已有 install-vlc.cmd 不会安装 Tailscale。

## 美国 Ubuntu

终端依次执行，从官方地址下载脚本、查看，再安装：

```bash
curl -fsSL https://tailscale.com/install.sh -o /tmp/elder-care-install-tailscale.sh
less /tmp/elder-care-install-tailscale.sh
sh /tmp/elder-care-install-tailscale.sh
sudo tailscale up
```

less 按 q 退出。按终端给出的登录地址在浏览器授权。授权地址不发到聊天。下载/安装失败先停止，不执行后续步骤。当前未在目标 Ubuntu 实测安装。

在 [管理页面](https://login.tailscale.com/admin/machines)看到两台电脑在线，记下中国笔记本的设备名或 Tailscale IP。在线只说明设备加入网络，不代表摄像头可达；中国现场登录、直连/中继的可用性仍需测试。

下一步：[03 中国临时网关设置](03-china-gateway.md)。[连接目录](../us-live-view-test.md)。
