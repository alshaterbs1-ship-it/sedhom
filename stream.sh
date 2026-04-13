#!/bin/bash
while true
do
  ffmpeg -re -stream_loop -1 -i "رابط_الفيديو" -i "رابط_الصوت" -c:v copy -c:a aac -ar 44100 -ab 128k -f flv "rtmp://a.rtmp.youtube.com/live2/مفتاح_البث"
done
