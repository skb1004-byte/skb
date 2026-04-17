#!/bin/bash

echo "🚀 Deploying Aisulusia Homepage to Cloudflare Pages..."
echo ""

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
    echo "❌ package.json을 찾을 수 없습니다. 프로젝트 디렉토리에서 실행하세요."
    exit 1
fi

# Build the project
echo "🔨 Building project..."
npm run build
echo "✅ Build complete"
echo ""

# Check if public directory exists
if [ ! -d "public" ]; then
    echo "❌ public 디렉토리가 없습니다."
    exit 1
fi

echo "📦 배포할 파일:"
ls -lh public/
echo ""

# Display deployment instructions
echo "📋 배포 방법:"
echo ""
echo "방법 1: Wrangler CLI를 사용한 직접 배포"
echo "$ wrangler pages publish public"
echo ""
echo "방법 2: GitHub에 푸시 후 Cloudflare Pages 자동 배포"
echo "$ git add ."
echo "$ git commit -m 'Deploy homepage'"
echo "$ git push origin main"
echo ""
echo "방법 3: cloudflare-pages-promote 스킬 사용"
echo "계정ID와 API 토큰으로 기존 배포 승격"
echo ""
echo "✨ public 디렉토리의 파일들이 배포 준비 완료!"
