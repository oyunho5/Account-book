#!/bin/sh
# 배포 전에 실행: 버전을 올려 열려 있는 페이지가 새 버전으로 새로고침되게 한다
V=$(TZ=Asia/Seoul date +%Y%m%d%H%M)
sed -i "s/const APP_VER='[0-9]*'/const APP_VER='$V'/" index.html
printf '{"v":"%s"}\n' "$V" > version.json
