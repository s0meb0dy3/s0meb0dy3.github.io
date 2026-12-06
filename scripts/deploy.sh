#!/bin/sh
# 一条命令发布博客：本地校验 → 提交 → 推送 → 服务器拉取构建 → 线上验证
# 用法：
#   npm run deploy                    # 用默认提交信息（含时间）
#   npm run deploy "新文章：xxx"       # 自定义提交信息
set -e

cd "$(dirname "$0")/.."

MSG="${1:-update: $(date '+%Y-%m-%d %H:%M')}"

echo "==> [1/5] 本地构建与断言校验（失败会中止，不会发布坏版本）"
npm test

echo "==> [2/5] 提交改动"
if [ -z "$(git status --porcelain)" ]; then
  echo "    工作区干净，跳过提交，直接部署当前版本"
else
  git add -A
  git commit -m "$MSG"
fi

echo "==> [3/5] 推送到 GitHub（同时触发 GitHub Pages 自动部署）"
git push origin main

echo "==> [4/5] 服务器拉取并重新构建"
ssh bot 'set -e; cd ~/s0meb0dy3.github.io && git pull && npm ci && npm run build'

echo "==> [5/5] 验证线上"
CODE=$(curl -sS -o /dev/null -w '%{http_code}' --max-time 20 https://peteryao.cn/)
echo "    https://peteryao.cn/ -> HTTP $CODE"
if [ "$CODE" = "200" ]; then
  echo "==> 发布完成 ✅"
else
  echo "==> 警告：线上返回 $CODE，请检查" >&2
  exit 1
fi
