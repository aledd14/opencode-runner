FROM node:20-slim

# تثبيت الأدوات الأساسية والـ Python لتشغيل كود الذكاء الاصطناعي
RUN apt-get update && apt-get install -y python3 python3-pip curl && rm -rf /var/lib/apt/lists/*

# تثبيت أداة OpenCode عالمياً داخل السيرفر
RUN npm install -g opencode-ai

# تحديد المنفذ (Port) الذي سيعمل عليه السيرفر (Render يتطلب منفذ 10000 أو متغير بيئة)
EXPOSE 10000

# أمر تشغيل السيرفر بشكل مباشر عند إقلاع المنصة
CMD ["opencode", "web", "--port", "10000"]
