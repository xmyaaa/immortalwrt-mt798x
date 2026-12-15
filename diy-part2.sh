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

set -euo pipefail

echo '替换jerrykuku的luci argon主题'
# rm -rf feeds/luci/themes/luci-theme-argon
# git clone -b master --single-branch https://github.com/jerrykuku/luci-theme-argon feeds/luci/themes/luci-theme-argon
echo '=========Replace luci theme argon OK!========='

echo '替换golang到1.27.x'
rm -rf feeds/packages/lang/golang
git clone -b 27.x --single-branch https://github.com/sbwml/packages_lang_golang feeds/packages/lang/golang
echo '=========Replace golang OK!========='

echo '校验 PassWall 界面与核心依赖 feeds'
test -d feeds/passwall/luci-app-passwall
test -d feeds/passwall_packages
find feeds/passwall_packages -name Makefile -type f -print -quit | grep -q .
echo '=========PassWall feeds source OK!========='

echo '升级 Rust 语言环境到 1.95.x'
rm -rf feeds/packages/lang/rust
git clone --depth=1 -b 1.95.x --single-branch https://github.com/yangxu52/openwrt-rust-backports feeds/packages/lang/rust
echo '<<< Completed Replace Rust 1.95.x <<<'

echo '修改Passwall检测规则'
# sed -i 's/socket" "iptables-mod-//g' feeds/luci/applications/luci-app-passwall/root/usr/share/passwall/app.sh
echo '=========ALTER passwall denpendcies check OK!========='


