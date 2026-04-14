#!/bin/bash
while true
do
  ffmpeg -re -stream_loop -1 -i "https://www.dropbox.com/scl/fi/ql20cwvtnac2c7o133o7q/1.mp4?rlkey=t57gj78ysyxhodeol8sjdejfi&st=4w89uvna&dl=1" -i "https://www.dropbox.com/scl/fi/aeq6hwkv91zzmw1izg62p/sunds1.mp3?rlkey=m6w1g3jp9p04ftbykl2hd1ru2&st=2w7uiwvw&dl=1" -c:v copy -c:a aac -b:a 128k -map 0:v:0 -map 1:a:0 -shortest -f flv "rtmp://a.rtmp.youtube.com/live2/hrum-691u-wazh-cf1c-02pc"
  sleep 3
done
