#!/bin/bash

echo "========================================"
echo "🚀 推送到 GitHub"
echo "========================================"
echo ""

# 配置 Git
echo "📋 配置 Git..."
git config user.name "zhouhahaharvey"
git config user.email "zhouhahaharvey@users.noreply.github.com"

# 添加远程仓库
echo "🔗 关联远程仓库..."
git remote add origin https://github.com/zhouhahaharvey/360-survey-prototype.git 2>/dev/null || echo "远程仓库已存在"

# 推送代码
echo "📤 推送代码..."
git push -u origin main

echo ""
echo "========================================"
if [ $? -eq 0 ]; then
    echo "✅ 推送成功！"
    echo ""
    echo "下一步："
    echo "1. 访问 https://github.com/zhouhahaharvey/360-survey-prototype"
    echo "2. 点击 Settings → Pages"
    echo "3. Source 选择 main branch，点击 Save"
    echo "4. 等待1分钟，访问："
    echo "   https://zhouhahaharvey.github.io/360-survey-prototype"
else
    echo "❌ 推送失败"
    echo "请检查："
    echo "1. 是否已在 GitHub 创建仓库 360-survey-prototype"
    echo "2. 用户名密码是否正确"
fi
echo "========================================"
