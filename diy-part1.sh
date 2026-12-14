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

在 feeds update 之前运行（工作目录：openwrt 源码根目录）
echo '添加Passwall依赖feeds'
# 添加 Passwall 依赖 feeds
cho '添加Passwall依赖feeds'
grep -qxF 'src-git-full passwall_luci https://github.com/Openwrt-Passwall/openwrt-passwall.git;main' feeds.conf.default ||
  sed -i '1 i src-git-full passwall_luci https://github.com/Openwrt-Passwall/openwrt-passwall.git;main' feeds.conf.default
grep -qxF 'src-git-full passwall_packages https://github.com/Openwrt-Passwall/openwrt-passwall-packages.git;main' feeds.conf.default ||
  sed -i '1 i src-git-full passwall_packages https://github.com/Openwrt-Passwall/openwrt-passwall-packages.git;main' feeds.conf.default
echo '=========Add passwall feeds source OK!========='

# 删除现存 helloworld
# sed -i '/helloworld/d' feeds.conf.default
sed -i '/^src-git.* helloworld /d' feeds.conf.default

#  更新所有 feeds
./scripts/feeds update -a
