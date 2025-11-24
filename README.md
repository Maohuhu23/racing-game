# 极速赛车游戏

一个使用纯 HTML5 Canvas 开发的街机风格赛车游戏。

## 本地预览

游戏已在本地运行，访问 http://localhost:8080 即可游玩！

## 部署方案（适合中国大陆访问）

### 方案一：GitHub Pages（推荐）✅
GitHub Pages 在中国大陆访问稳定，完全免费。

**部署步骤：**
```bash
# 1. 初始化 git 仓库（如果还没有）
git init
git add .
git commit -m "初始提交：极速赛车游戏"

# 2. 在 GitHub 创建新仓库，然后推送代码
git remote add origin https://github.com/你的用户名/racing-game.git
git branch -M main
git push -u origin main

# 3. 在 GitHub 仓库设置中启用 Pages
# Settings -> Pages -> Source: main branch -> 保存
```

访问地址：`https://你的用户名.github.io/racing-game/`

### 方案二：Gitee Pages（国内推荐）🇨🇳
Gitee 是国内的 Git 托管平台，访问速度极快。

**部署步骤：**
```bash
# 1. 在 Gitee 创建新仓库
# 2. 推送代码
git remote add gitee https://gitee.com/你的用户名/racing-game.git
git push gitee main

# 3. 在 Gitee 仓库中点击「服务」->「Gitee Pages」->「启动」
```

访问地址：`https://你的用户名.gitee.io/racing-game/`

### 方案三：Vercel（备选）
虽然在部分地区可能较慢，但部署最简单。

**部署步骤：**
```bash
# 1. 安装 Vercel CLI
npm install -g vercel

# 2. 部署
vercel --prod
```

### 方案四：简易自托管
如果你有自己的服务器：

```bash
# 将整个 racing-game 文件夹上传到服务器的 web 目录
# 例如：/var/www/html/racing-game/
# 然后通过 http://你的域名/racing-game/ 访问
```

## 游戏说明

- **电脑控制**：← → 方向键或 A/D 键
- **手机控制**：左右滑动屏幕
- **目标**：躲避迎面而来的车辆，生存越久得分越高！
- **特色**：无固定车道，全路面随机生成，考验你的反应速度！

## 技术栈

- HTML5 Canvas
- JavaScript (纯原生)
- TailwindCSS (通过 CDN)
- Google Fonts

## 特性

✨ 响应式设计，支持桌面和移动设备
✨ 本地存储最高分记录
✨ 动态难度提升系统
✨ 爆炸粒子效果
✨ 街机风格像素字体

---

**提示**：游戏已在本地 http://localhost:8080 运行，你可以立即开始游玩！
