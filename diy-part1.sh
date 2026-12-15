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

# 在 feeds update 之前运行（工作目录：openwrt 源码根目录）
set -euo pipefail

echo '添加 PassWall feeds（底层核心在前，界面在后）'

# 可选固定版本：例如 PASSWALL_PACKAGES_REF=main 或提交号
packages_ref="${PASSWALL_PACKAGES_REF:-main}"
passwall_ref="${PASSWALL_REF:-main}"

# 先清理旧的 PassWall 行，避免重复或残留分支名导致 feeds 冲突
sed -i '/^src-git-full[[:space:]]\+passwall_packages[[:space:]]/d; /^src-git-full[[:space:]]\+passwall[[:space:]]/d' feeds.conf.default

# packages feed 提供核心组件，passwall feed 提供 LuCI 界面；统一放在自定义 feed 最前部
{
  printf 'src-git-full passwall_packages https://github.com/Openwrt-Passwall/openwrt-passwall-packages.git;%s\n' "$packages_ref"
  printf 'src-git-full passwall https://github.com/Openwrt-Passwall/openwrt-passwall.git;%s\n' "$passwall_ref"
  cat feeds.conf.default
} > feeds.conf.default.tmp
mv feeds.conf.default.tmp feeds.conf.default

# 删除现存 helloworld，避免软件源或包名冲突
sed -i '/helloworld/d' feeds.conf.default

echo '=========Add PassWall feeds OK!========='


