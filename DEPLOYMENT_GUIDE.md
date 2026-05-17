# 🚀 GitHub Pages Deployment Guide
# PSAM Regional Seller Dashboard 部署指南

## 📋 Prerequisites / 前置要求

✅ Git repository initialized (DONE)
✅ All files committed (DONE)
✅ You need a GitHub account

## 🔧 Step-by-Step Deployment / 分步部署指南

### Step 1: Create GitHub Repository / 创建GitHub仓库

1. **Go to GitHub**
   - Visit: https://github.com/new
   - 访问: https://github.com/new

2. **Repository Settings / 仓库设置**
   ```
   Repository name: psam-regional-seller-dashboard
   Description: PSAM Regional Seller Performance Analytics Dashboard
   Visibility: Public (for GitHub Pages to work for free)
   
   ⚠️ DO NOT initialize with README, .gitignore, or license
   ```

3. **Click "Create repository" / 点击"创建仓库"**

### Step 2: Push Code to GitHub / 推送代码到GitHub

After creating the repository, GitHub will show you commands. Use these:
创建仓库后，GitHub会显示命令。使用以下命令：

**Option A: If you see the "Quick setup" page**

Run these commands in your terminal (already in the correct directory):
在终端运行以下命令（已在正确目录）：

```bash
cd "/Users/kaijwu/PSAM_Regional_Seller_Dashboard_Package 3"

# Add the remote repository (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/psam-regional-seller-dashboard.git

# Rename branch to main if needed
git branch -M main

# Push to GitHub
git push -u origin main
```

**Replace `YOUR_USERNAME` with your actual GitHub username!**
**将 `YOUR_USERNAME` 替换为你的实际GitHub用户名！**

### Step 3: Enable GitHub Pages / 启用GitHub Pages

1. **Go to Repository Settings / 进入仓库设置**
   - Click on "Settings" tab in your repository
   - 点击仓库中的"Settings"标签

2. **Navigate to Pages / 导航到Pages**
   - In the left sidebar, click "Pages"
   - 在左侧边栏，点击"Pages"

3. **Configure Source / 配置源**
   ```
   Source: Deploy from a branch
   Branch: main
   Folder: / (root)
   ```

4. **Click "Save" / 点击"保存"**

### Step 4: Wait for Deployment / 等待部署

- GitHub Pages will build your site (takes 1-3 minutes)
- GitHub Pages会构建你的站点（需要1-3分钟）

- You'll see a message: "Your site is live at https://YOUR_USERNAME.github.io/psam-regional-seller-dashboard/"
- 你会看到消息："Your site is live at https://YOUR_USERNAME.github.io/psam-regional-seller-dashboard/"

### Step 5: Access Your Dashboard / 访问你的看板

Your public URL will be:
你的公共URL将是：

```
https://YOUR_USERNAME.github.io/psam-regional-seller-dashboard/
```

**Direct Links / 直接链接:**

- Landing Page / 首页:
  `https://YOUR_USERNAME.github.io/psam-regional-seller-dashboard/`

- English GMV Overview / 英文GMV看板:
  `https://YOUR_USERNAME.github.io/psam-regional-seller-dashboard/PSAM_Regional_Seller_Management.html`

- English Performance Overview / 英文绩效看板:
  `https://YOUR_USERNAME.github.io/psam-regional-seller-dashboard/PSAM_Seller_Performance_Management.html`

- Chinese GMV Overview / 中文GMV看板:
  `https://YOUR_USERNAME.github.io/psam-regional-seller-dashboard/福建区域卖家看板.html`

- Chinese Performance Overview / 中文绩效看板:
  `https://YOUR_USERNAME.github.io/psam-regional-seller-dashboard/福建卖家绩效管理.html`

---

## 🔄 Updating Your Dashboard / 更新你的看板

When you need to update the dashboard:
当你需要更新看板时：

```bash
cd "/Users/kaijwu/PSAM_Regional_Seller_Dashboard_Package 3"

# Make your changes, then:
git add .
git commit -m "Update dashboard data"
git push origin main

# GitHub Pages will automatically rebuild (1-3 minutes)
```

---

## ⚠️ Troubleshooting / 故障排除

**Problem: Pages not deploying**
问题：Pages未部署

Solution:
1. Check that repository is Public
2. Verify Pages is enabled in Settings > Pages
3. Wait 3-5 minutes after pushing
4. Check Actions tab for build status

**Problem: Charts not showing**
问题：图表不显示

Solution:
- GitHub Pages requires internet connection (Chart.js CDN)
- Check browser console for errors
- Verify all files are pushed to GitHub

**Problem: Chinese filenames not working**
问题：中文文件名不工作

Solution:
- URL encode the Chinese characters
- Or use the English versions
- Or create redirects

---

## 📊 Repository Structure / 仓库结构

```
psam-regional-seller-dashboard/
├── index.html                                  (Landing page)
├── PSAM_Regional_Seller_Management.html        (EN: GMV)
├── PSAM_Seller_Performance_Management.html     (EN: Performance)
├── 福建区域卖家看板.html                          (CN: GMV)
├── 福建卖家绩效管理.html                          (CN: Performance)
├── fujian_weekly_detail_2026.csv              (Data)
├── PSAM_Dashboard_README.txt                   (User guide)
└── DEPLOYMENT_GUIDE.md                         (This file)
```

---

## 🎯 Quick Commands Reference / 快速命令参考

```bash
# Navigate to project
cd "/Users/kaijwu/PSAM_Regional_Seller_Dashboard_Package 3"

# Check status
git status

# View remote
git remote -v

# Add remote (first time only, replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/psam-regional-seller-dashboard.git

# Push to GitHub
git push -u origin main

# Pull latest changes
git pull origin main
```

---

## ✅ Checklist / 检查清单

- [ ] Create GitHub repository
- [ ] Add remote origin
- [ ] Push code to GitHub
- [ ] Enable GitHub Pages in Settings
- [ ] Wait for deployment
- [ ] Test the public URL
- [ ] Share the URL with team

---

## 📞 Support / 支持

If you encounter issues:
如果遇到问题：

1. Check GitHub Pages documentation: https://pages.github.com/
2. Verify all files are committed: `git status`
3. Check GitHub Actions for build errors
4. Ensure repository is Public

---

**🎉 Once deployed, your dashboard will be accessible worldwide!**
**🎉 部署完成后，你的看板将可以在全球范围内访问！**

