#!/bin/bash

echo "🚀 极速赛车游戏 - GitHub Pages 部署脚本"
echo "========================================="
echo ""

# 检查是否已经初始化 git
if [ ! -d ".git" ]; then
    echo "📦 初始化 Git 仓库..."
    git init
    git add .
    git commit -m "初始提交：极速赛车游戏"
    echo "✅ Git 仓库初始化完成"
    echo ""
fi

echo "请输入你的 GitHub 用户名："
read username

echo ""
echo "请输入仓库名称（建议: racing-game）："
read reponame

echo ""
echo "📤 准备推送到 GitHub..."
echo "远程地址: https://github.com/$username/$reponame.git"
echo ""

# 检查是否已经添加了 origin
if git remote | grep -q "origin"; then
    echo "⚠️  检测到已存在 origin，正在移除..."
    git remote remove origin
fi

git remote add origin "https://github.com/$username/$reponame.git"
git branch -M main

echo ""
echo "🔐 准备推送代码到 GitHub..."
echo "（你可能需要输入 GitHub 的用户名和密码/Token）"
echo ""

git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 代码推送成功！"
    echo ""
    echo "📋 接下来的步骤："
    echo "1. 访问 https://github.com/$username/$reponame"
    echo "2. 点击 'Settings' -> 'Pages'"
    echo "3. 在 'Source' 下选择 'main' 分支"
    echo "4. 点击 'Save'"
    echo "5. 等待几分钟后访问："
    echo ""
    echo "   🎮 https://$username.github.io/$reponame/"
    echo ""
    echo "🎉 部署完成！"
else
    echo ""
    echo "❌ 推送失败！请检查："
    echo "1. GitHub 仓库是否已创建"
    echo "2. 用户名和仓库名是否正确"
    echo "3. 是否有推送权限"
    echo ""
    echo "💡 你也可以手动创建仓库后再运行此脚本"
fi
