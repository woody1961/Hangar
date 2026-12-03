# A small Linux desktop for trying the Linux Hangar programs from any computer with Docker: a virtual screen with a
# window manager, shown in your web browser through noVNC. Used by scripts/try-linux.sh.
FROM debian:bookworm
RUN apt-get update && apt-get install -y --no-install-recommends \
      xvfb x11vnc novnc websockify fluxbox x11-utils x11-apps \
      libegl1 libgles2 libgl1-mesa-dri libwayland-client0 libwayland-cursor0 libwayland-egl1 \
      libx11-xcb1 libxkbcommon-x11-0 libxcursor1 libvulkan1 \
      fonts-dejavu-core fonts-noto-core ca-certificates \
    && rm -rf /var/lib/apt/lists/*
COPY start.sh /usr/local/bin/start-desktop
RUN chmod +x /usr/local/bin/start-desktop
RUN mkdir -m 700 /tmp/runtime \
    && mkdir -p /root/.fluxbox && echo "background: none" > /root/.fluxbox/overlay
ENV DISPLAY=:1 LIBGL_ALWAYS_SOFTWARE=1 XDG_RUNTIME_DIR=/tmp/runtime
EXPOSE 6080
CMD ["/usr/local/bin/start-desktop"]
