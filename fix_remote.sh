#!/bin/bash
# 自动修复 Git remote + Git LFS endpoint 指向

# 你的 GitHub 仓库
GITHUB_REPO="https://github.com/dingxinyi123/dingpilot.git"

echo "=== Step1: 修复 git remote ==="
git remote remove origin 2>/dev/null
git remote add origin "$GITHUB_REPO"
echo "当前 remote:"
git remote -v

echo
echo "=== Step2: 修复 Git LFS endpoint ==="
git lfs uninstall
git lfs install
git lfs endpoint set origin "$GITHUB_REPO/info/lfs"

echo
echo "=== Step3: 检查 LFS 配置 ==="
git lfs env | grep Endpoint

echo
echo "=== Step4: 确认 .gitattributes ==="
if [ ! -f ".gitattributes" ]; then
  echo "*.bin filter=lfs diff=lfs merge=lfs -text" > .gitattributes
  echo "*.tar.zst filter=lfs diff=lfs merge=lfs -text" >> .gitattributes
  echo "*.mp4 filter=lfs diff=lfs merge=lfs -text" >> .gitattributes
  echo "*.jpg filter=lfs diff=lfs merge=lfs -text" >> .gitattributes
  git add .gitattributes
  git commit -m "Add LFS tracking rules"
fi

echo
echo "=== Step5: 推送到 GitHub ==="
git push -u origin vw-mlb
