#!/bin/bash

echo "🚀 פריסת VidorAI ל-GitHub Pages"
echo "================================"

# בדיקות בסיסיות
if ! command -v git &> /dev/null; then
    echo "❌ Git לא מותקן"
    exit 1
fi

if ! command -v npm &> /dev/null; then
    echo "❌ npm לא מותקן"
    exit 1
fi

# בדיקה אם זה repository של Git
if [ ! -d ".git" ]; then
    echo "❌ זה לא Git repository"
    echo "הרץ: git init && git remote add origin YOUR_REPO_URL"
    exit 1
fi

echo "📦 מתקין תלויות..."
npm install

echo "🔨 בונה את הפרויקט..."
npm run build

echo "📤 מעלה ל-GitHub..."
git add .
git commit -m "Deploy VidorAI to GitHub Pages"
git push origin main

echo "🌐 מפעיל GitHub Pages..."
npm run deploy

echo ""
echo "✅ הפריסה הושלמה!"
echo ""
echo "🔗 הכלי יהיה זמין בכתובת:"
echo "https://$(git config --get remote.origin.url | sed 's/.*github.com[:/]$$[^/]*$$\/$$[^.]*$$.*/\1.github.io\/\2/')/"
echo ""
echo "⏰ זה יכול לקחת כמה דקות עד שהאתר יהיה זמין"
