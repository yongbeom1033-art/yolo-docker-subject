#!/bin/bash

IMG_URL=$1

if [ -z "$IMG_URL" ]; then
    echo "이미지 URL을 입력하세요."
    exit 1
fi

echo "Downloading image from: $IMG_URL"
curl -L $IMG_URL -o input.jpg

echo "Running YOLOv3..."
./darknet detect cfg/yolov3.cfg yolov3.weights input.jpg -dont_show
