#!/bin/bash

# 1. 사용자가 입력한 URL이 있는지 확인
if [ -z "$1" ]; then
    echo "Error: Please provide an image URL."
    exit 1
fi

# 2. URL에서 이미지 다운로드 (파일명을 input.jpg로 저장)
# URL을 인자로 받음.
wget -O data/input.jpg "$1" -q

# 3. Darknet YOLOv3 실행
# -dont_show 옵션을 추가하여 윈도우 창을 띄우지 않게 한다 (서버/도커 환경용).
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights data/input.jpg -dont_show < data/input.jpg