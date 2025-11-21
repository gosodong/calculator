# 1. 베이스 이미지: 가볍고 안정적인 Nginx 사용
FROM nginx:alpine

# 2. 메타데이터 (선택사항)
LABEL maintainer="thunder95@gmail.com"

# 3. 파일 복사: 로컬의 index.html을 Nginx의 기본 경로로 복사
COPY index.html /usr/share/nginx/html/index.html

# 4. 포트 노출: 컨테이너 내부에서 80번 포트를 사용함을 명시
EXPOSE 80

# 5. 실행 명령: Nginx를 포그라운드에서 실행 (컨테이너가 바로 죽지 않게 함)
CMD ["nginx", "-g", "daemon off;"]