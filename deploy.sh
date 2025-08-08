#!/bin/bash

echo "🚀 פריסת VidorAI לאינטרנט"
echo "=========================="

# בדיקת תלויות
if ! command -v npm &> /dev/null; then
    echo "❌ npm לא מותקן"
    exit 1
fi

# התקנת תלויות
echo "📦 מתקין תלויות..."
npm install

# בניית הפרויקט
echo "🔨 בונה את הפרויקט..."
npm run build

# פריסה לVercel
if command -v vercel &> /dev/null; then
    echo "🌐 פורס לVercel..."
    vercel --prod
else
    echo "⚠️ Vercel CLI לא מותקן"
    echo "התקן עם: npm i -g vercel"
    echo "או פרוס ידנית את תיקיית build/"
fi

echo "✅ הפריסה הושלמה!"
