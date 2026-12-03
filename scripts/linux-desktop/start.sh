#!/bin/sh
# Starts the virtual desktop and Hangar inside the container. Hangar is started again if its window is closed, so it
# can be tried more than once. The program is mounted at /hangar-program; Hangar's folder at /hangar.
Xvfb :1 -screen 0 1440x900x24 -nolisten tcp &
sleep 1
fluxbox >/dev/null 2>&1 &
x11vnc -display :1 -nopw -forever -shared -quiet -rfbport 5900 -localhost >/dev/null 2>&1 &
websockify --web /usr/share/novnc 6080 localhost:5900 >/dev/null 2>&1 &
while true; do
  HANGAR_HOME=/hangar /hangar-program
  sleep 2
done
