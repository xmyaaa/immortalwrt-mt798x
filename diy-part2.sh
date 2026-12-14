#!/bin/bash
#
#Copyright 2021-2024 yangxu52<https://github.com/yangxu52>
#
#Licensed under the Apache License, Version 2.0 (the "License");
#you may not use this file except in compliance with the License.
#You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
#Unless required by applicable law or agreed to in writing, software
#distributed under the License is distributed on an "AS IS" BASIS,
#WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
#See the License for the specific language governing permissions and
#limitations under the License.

# 在 feeds install 和 .config 就位之后运行（工作目录：openwrt 源码根目录）
echo '替换jerrykuku的luci argon主题'
# rm -rf feeds/luci/themes/luci-theme-argon
# git clone -b master --single-branch https://github.com/jerrykuku/luci-theme-argon feeds/luci/themes/luci-theme-argon
echo '=========Replace luci theme argon OK!========='

echo '替换golang到1.27.x'
rm -rf feeds/packages/lang/golang
git clone -b 27.x --single-branch https://github.com/sbwml/packages_lang_golang feeds/packages/lang/golang
echo '=========Replace golang OK!========='

echo '替换Passwall软件'
rm -rf feeds/luci/applications/luci-app-passwall/*
git clone -b main --single-branch https://github.com/xiaorouji/openwrt-passwall passwall
mv passwall/luci-app-passwall/* feeds/luci/applications/luci-app-passwall/
rm -rf passwall
echo '=========Replace passwall source OK!========='

echo '升级 Rust 语言环境到 1.95.x'
rm -rf feeds/packages/lang/rust
git clone --depth=1 -b 1.95.x --single-branch https://github.com/yangxu52/openwrt-rust-backports feeds/packages/lang/rust
echo '<<< Completed Replace Rust 1.95.x <<<'

echo '刷新本地软件源索引'
./scripts/feeds update -i packages
./scripts/feeds update -i luci

echo '修改路由器默认后台 IP 为 192.168.10.1'
sed -i 's/192.168.1.1/192.168.10.1/g' package/base-files/files/bin/config_generate
echo '=========Alert Default IP OK!========='
