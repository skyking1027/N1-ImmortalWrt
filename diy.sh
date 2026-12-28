#!/bin/bash

# Remove packages
#rm -rf feeds/packages/net/v2ray-geodata
#rm -rf feeds/luci/applications/luci-app-daed

#去除自动升级
sed -i '/luci-app-attendedsysupgrade/d' feeds/luci/collections/luci/Makefile

# 添加源
#echo "src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main" >> "feeds.conf.default"
sed -i '$a src-git smpackage https://github.com/kenzok8/small-package' feeds.conf.default

# 更新 feeds（第一次）
./scripts/feeds update -a
./scripts/feeds install -a
# 去掉 smpackage feed 里的 luci-app-tailscale: 它依赖官方 tailscale 核心包,
# 与 whzhni1 版自带的 /etc/config/tailscale、/etc/init.d/tailscale 文件冲突
rm -rf package/feeds/smpackage/luci-app-tailscale
# Add packages
git clone --depth=1 https://github.com/ophub/luci-app-amlogic package/amlogic
# Vantage 主题 + 仪表盘
git clone --depth=1 https://github.com/anothaDev/luci-theme-vantage /tmp/vantage
cp -r /tmp/vantage/luci-theme-vantage package/luci-theme-vantage
cp -r /tmp/vantage/luci-app-vantage package/luci-app-vantage
# Tailscale LuCI 管理界面 (核心二进制运行时在界面里下载)
git clone --depth=1 https://github.com/whzhni1/luci-app-tailscale /tmp/luci-app-tailscale
cp -r /tmp/luci-app-tailscale/luci-app-tailscale package/luci-app-tailscale
#git clone #https://github.com/kenzok8/openwrt-clashoo.git package/openwrt-clashoo
#git clone  https://github.com/linkease/luci-app-linkease package/linkease
#git clone  https://github.com/gdy666/luci-app-lucky.git package/lucky
#git_sparse_clone main https://github.com/kenzok8/small-package luci-app-floatip floatip
#git_sparse_clone main https://github.com/kiddin9/kwrt-packages luci-app-onliner
#git_sparse_clone https://github.com/VIKINGYFY/packages luci-app-homeproxy
#git clone https://github.com/QiuSimons/luci-app-daed package/daed

# 加入OpenClash核心
#chmod -R a+x $GITHUB_WORKSPACE/preset-clash-core.sh
#$GITHUB_WORKSPACE/N1/preset-clash-core.sh

echo "
# 插件
CONFIG_PACKAGE_luci-app-amlogic=y
CONFIG_PACKAGE_luci-app-openclash=y
#CONFIG_PACKAGE_luci-proto-wireguard=y
CONFIG_PACKAGE_luci-app-daed=y
CONFIG_PACKAGE_luci-app-linkease=y
CONFIG_PACKAGE_luci-app-nikki=y
" >> .config

# 修改默认IP
#sed -i 's/192.168.1.1/192.168.2.254/g' package/base-files/files/bin/config_generate

# 修改默认主题: Vantage 自带 uci-defaults, 首次启动自动设为默认, 无需改 luci collection

# 修改主机名
sed -i 's/ImmortalWrt/OpenWrt/g' package/base-files/files/bin/config_generate
