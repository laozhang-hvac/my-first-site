#!/usr/bin/env bash
# 把两个网站的原位源码同步进本存档仓库并提交
# 用法：bash sync-from-source.sh
set -e

REPO="$(cd "$(dirname "$0")" && pwd)"
SRC_MC="C:/Users/Administrator/WorkBuddy/2026-11-16-14-31-12/mingchuan-website"
SRC_KT="C:/Users/Administrator/Desktop/我的编程学习/网站发布"

[ -d "$SRC_MC" ] || { echo "找不到明川官网源码目录: $SRC_MC"; exit 1; }
[ -d "$SRC_KT" ] || { echo "找不到空调之家源码目录: $SRC_KT"; exit 1; }

cp -r "$SRC_MC/." "$REPO/mingchuan-website/"
cp -r "$SRC_KT/." "$REPO/laozhang-hvac-home/"

cd "$REPO"
git add -A
if git diff --cached --quiet; then
  echo "无变化，未提交。"
else
  git commit -m "周更同步: $(date '+%Y-%m-%d %H:%M')"
  echo "已同步并提交。"
fi
