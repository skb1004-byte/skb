# Aisulusia 홈페이지 배포 가이드

## 📤 배포 준비 완료! ✅

새 홈페이지가 빌드되어 배포 준비 완료:
- `public/index.html` (3.5 KB)
- `public/styles.css` (5.1 KB)  
- `public/script.js` (2.8 KB)

**총 크기: 11.4 KB** - 빠른 로딩 보장!

## 🚀 배포 방법

### 옵션 1: Wrangler CLI (가장 빠름)

```bash
# 1. 로그인
wrangler login

# 2. 배포
wrangler pages publish public
```

**단계별:**
1. `wrangler login` 실행
2. 브라우저에서 인증
3. `wrangler pages publish public` 실행
4. 프로젝트 이름: `aisulusia-homepage` (또는 기존 프로젝트명)
5. 배포 완료!

### 옵션 2: GitHub + Cloudflare Pages (자동 배포)

```bash
# 1. Git 초기화
git init
git add .
git commit -m "Aisulusia homepage - new build"

# 2. GitHub에 푸시
git remote add origin https://github.com/YOUR-USERNAME/aisulusia-homepage.git
git push -u origin main

# 3. Cloudflare Pages에서 연결
# - https://dash.cloudflare.com 접속
# - Pages > 프로젝트 생성
# - GitHub 연결
# - 빌드 설정: npm run build
# - 출력 디렉토리: public
```

### 옵션 3: 직접 REST API 사용

```bash
#!/bin/bash

# 설정
ACCOUNT_ID="your-account-id"
API_TOKEN="your-api-token"
PROJECT_NAME="aisulusia-homepage"

# 배포
curl -X POST "https://api.cloudflare.com/client/v4/accounts/$ACCOUNT_ID/pages/projects/$PROJECT_NAME/deployments" \
  -H "Authorization: Bearer $API_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "branch": "main"
  }'
```

## 📋 필요한 정보

### 계정 ID 찾기
1. https://dash.cloudflare.com 접속
2. 오른쪽 사이드바에서 "Account ID" 복사

### API 토큰 생성
1. https://dash.cloudflare.com/profile/api-tokens
2. "Create Token" 클릭
3. "Pages - Edit" 권한 선택
4. 토큰 복사

## ✨ 배포 후 설정

### 1. 도메인 연결
```
Cloudflare Pages 대시보드 > 프로젝트 > Settings > Domain
```

### 2. GitHub Secrets 설정 (자동 배포)
```
Repository Settings > Secrets and variables > Actions
- CLOUDFLARE_API_TOKEN
- CLOUDFLARE_ACCOUNT_ID
```

## 🔍 배포 상태 확인

### Wrangler로 확인
```bash
wrangler pages project list
wrangler pages deployment list
```

### Cloudflare 대시보드에서 확인
1. https://dash.cloudflare.com
2. Pages > 프로젝트명
3. Deployments 탭에서 최신 배포 상태 확인

## 🛠️ 배포 후 트러블슈팅

### 404 오류
- 빌드 출력 디렉토리가 `public`인지 확인
- `public/index.html`이 존재하는지 확인

### 스타일/스크립트 로딩 안됨
- Cloudflare 캐시 삭제 (Purge Cache)
- 브라우저 캐시 삭제 (Ctrl+Shift+Del)

### 배포 실패
- API 토큰 권한 확인 (Pages - Edit 권한 필요)
- 계정 ID 정확성 확인
- 프로젝트 이름이 정확한지 확인

## 📊 배포된 사이트

```
URL: https://aisulusia.com/
Pages: 1 (단일 페이지)
로딩 시간: < 2초
상태: ✅ 이미지 의존도 없음 (즉시 작동)
```

## ✅ 배포 체크리스트

- [ ] 로컬에서 `npm run preview` 테스트 완료
- [ ] GitHub에 커밋 & 푸시
- [ ] Cloudflare Pages 프로젝트 생성
- [ ] 도메인 설정 완료
- [ ] 라이브 사이트 테스트
- [ ] 모바일 반응형 확인
- [ ] 모든 링크 작동 확인

## 🎯 다음 단계

1. **즉시**: 옵션 1 또는 2로 배포
2. **10분 후**: https://aisulusia.com 확인
3. **추후**: 콘텐츠 커스터마이징
4. **추후**: 분석 & 모니터링 설정

---

**필요하신 계정ID와 API토큰이 있으시면, 자동 배포를 진행하겠습니다!**
