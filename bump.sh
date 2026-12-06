#!/bin/sh
# 사용: sh bump.sh  → 오늘 날짜 기준으로 버전 번호를 올리고 index.html·version.json에 반영
d=$(TZ=Asia/Seoul date +%Y.%m.%d)
cur=$(sed -n "s/^const APP_VERSION='\([^']*\)';/\1/p" index.html)
case "$cur" in "$d"-*) n=$(( ${cur##*-} + 1 ));; *) n=1;; esac
v="$d-$n"
sed -i "s/^const APP_VERSION='[^']*';/const APP_VERSION='$v';/" index.html
printf '{"v":"%s"}\n' "$v" > version.json
echo "$v"
