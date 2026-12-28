#!/bin/bash

# 添加 nikki feed
#grep -qF 'src-git nikki' feeds.conf.default || \
  #echo "src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main" >> feeds.conf.default
sed -i '$a src-git kiddin9 https://github.com/kiddin9/op-packages' feeds.conf.default
# 更新 feeds
./scripts/feeds update -a

# 克隆自定义包
git clone --depth=1 https://github.com/ophub/luci-app-amlogic package/luci-app-amlogic || true
#git clone --depth=1 https://github.com/Zerogiven-OpenWRT-Packages/luci-app-podman.git package/luci-app-podman || true
rm -rf package/feeds/kiddin9/luci-app-tailscale
# Add packages
git clone --depth=1 https://github.com/ophub/luci-app-amlogic package/amlogic
# Vantage 主题 + 仪表盘
git clone --depth=1 https://github.com/anothaDev/luci-theme-vantage /tmp/vantage
cp -r /tmp/vantage/luci-theme-vantage package/luci-theme-vantage
cp -r /tmp/vantage/luci-app-vantage package/luci-app-vantage
# Tailscale LuCI 管理界面 (核心二进制运行时在界面里下载)
git clone --depth=1 https://github.com/whzhni1/luci-app-tailscale /tmp/luci-app-tailscale
cp -r /tmp/luci-app-tailscale/luci-app-tailscale package/luci-app-tailscale
# FileBrowser LuCI 界面 (核心二进制首次运行时在界面里下载, 默认存 /tmp, 建议改 /usr/bin)
git clone --depth=1 https://github.com/OldCoding/luci-app-filebrowser package/luci-app-filebrowser
# 安装 feeds
./scripts/feeds install -a
# 若 feed 里也有同名包, 删掉 feed 版, 只留上面克隆的 OldCoding 版
rm -rf package/feeds/kiddin9/luci-app-filebrowser
# 修改主机名
sed -i 's/ImmortalWrt/OpenWrt/g' package/base-files/files/bin/config_generate
