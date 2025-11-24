#!/bin/bash

echo "🚀 极速赛车游戏 - Gitee Pages 部署脚本（国内推荐）"
echo "================================================"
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

echo "请输入你的 Gitee 用户名："
read username

echo ""
echo "请输入仓库名称（建议: racing-game）："
read reponame

echo ""
echo "📤 准备推送到 Gitee..."
echo "远程地址: https://gitee.com/$username/$reponame.git"
echo ""

# 检查是否已经添加了 gitee
if git remote | grep -q "gitee"; then
    echo "⚠️  检测到已存在 gitee remote，正在移除..."
    git remote remove gitee
fi

git remote add gitee "https://gitee.com/$username/$reponame.git"
git branch -M main

echo ""
echo "🔐 准备推送代码到 Gitee..."
echo "（你可能需要输入 Gitee 的用户名和密码）"
echo ""

git push -u gitee main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 代码推送成功！"
    echo ""
    echo "📋 接下来的步骤："
    echo "1. 访问 https://gitee.com/$username/$reponame"
    echo "2. 点击仓库页面的 '服务' -> 'Gitee Pages'"
    echo "3. 点击 '启动' 按钮"
    echo "4. 等待部署完成后访问："
    echo ""
    echo "   🎮 https://$username.gitee.io/$reponame/"
    echo ""
    echo "🎉 部署完成！"
    echo ""
    echo "💡 提示："
    echo "- Gitee Pages 首次部署可能需要人工审核"
    echo "- 审核通过后，访问速度在国内非常快！"
    echo "- 每次更新代码后，需要在 Gitee Pages 页面点击'更新'按钮"
else
    echo ""
    echo "❌ 推送失败！请检查："
    echo "1. Gitee 仓库是否已创建"
    echo "2. 用户名和仓库名是否正确"
    echo "3. 是否有推送权限"
    echo ""
    echo "💡 你也可以手动在 Gitee 创建仓库后再运行此脚本"
fi
