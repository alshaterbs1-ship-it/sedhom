#!/bin/bash
while true
do
  ffmpeg -re -stream_loop -1 -i "https://www.dropbox.com/scl/fi/f2ptasdrcnjs3ugyxskq6/trump01.mp4?rlkey=q3znbhuosusp1vljepb10z6lp&st=0savbnea&dl=1" -i "https://www.dropbox.com/scl/fi/aeq6hwkv91zzmw1izg62p/sunds1.mp3?rlkey=m6w1g3jp9p04ftbykl2hd1ru2&st=qqzc26ix&dl=1" -c:v copy -c:a aac -ar 44100 -ab 128k -f flv "rtmp://a.rtmp.youtube.com/live2/yddz-ad16-92qm-gmgu-2sv6"
done
