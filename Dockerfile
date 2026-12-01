# svg-render: the RunPod image for Barahmasa Tales' code-drawn (SVG) video renders (1 Dec 2026).
# = RunPod's own base image (keeps its SSH start-up: PUBLIC_KEY) + everything runpod_render.py used to install on every
# pod (~4-6 min a render): ffmpeg, fonts (Arial via ttf-mscorefonts, Noto, DejaVu), Node 20, Playwright 1.48.2 + Chrome.
# Only public software: no scenes, keys or voices (those are uploaded for each render).
# Chrome is frozen at build time (same version every render); rebuild only on purpose, then re-run the A/B test.
FROM runpod/base:0.6.2-cpu
ENV DEBIAN_FRONTEND=noninteractive
RUN echo ttf-mscorefonts-installer msttcorefonts/accepted-mscorefonts-eula select true | debconf-set-selections \
 && apt-get update -qq \
 && apt-get install -y -qq ffmpeg fonts-noto-core fonts-dejavu-core ttf-mscorefonts-installer python3 curl ca-certificates \
 && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
 && apt-get install -y -qq nodejs \
 && mkdir -p /w && cd /w && npm i -s playwright-core@1.48.2 playwright@1.48.2 \
 && npx -y playwright@1.48.2 install --with-deps chrome \
 && rm -rf /var/lib/apt/lists/* /root/.npm \
 && echo "svg-render image $(date -u +%Y-%m-%d): node $(node -v), $(google-chrome --version)" > /w/IMAGE_VERSION.txt
