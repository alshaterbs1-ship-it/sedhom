#!/bin/bash
while true
do
  ffmpeg -re -stream_loop -1 -i "VIDEO_URL" -i "AUDIO_URL" -c:v copy -c:a aac -ar 44100 -ab 128k -f flv "rtmp://a.rtmp.youtube.com/live2/STREAM_KEY"
done
