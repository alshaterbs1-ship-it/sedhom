sudo apt update && sudo apt install -y ffmpeg screen && screen -S twitch_trump bash -c 'while true; do \
    ffmpeg -re -stream_loop -1 -i "trump.mp4" -i "sunds1.mp3" \
    -vf "scale=1280:720,format=yuv420p" \
    -c:v libx264 -preset ultrafast -tune stillimage -b:v 2500k -maxrate 2500k -bufsize 5000k \
    -g 60 -c:a aac -b:a 128k -ar 44100 \
    -map 0:v:0 -map 1:a:0 -shortest \
    -f flv "rtmp://live.twitch.tv/app/live_1475833854_EllQt2F28GJksEFK4qMwXse0roUgeW"; \
    sleep 5; \
done'
