# The browser version of gleep. The first stage bundles the interface fonts, the second serves the page.
FROM node:22-alpine AS build
WORKDIR /gleep
COPY package.json package-lock.json ./
# --ignore-scripts skips the Electron download, which only the desktop app needs
RUN npm ci --ignore-scripts
COPY scripts ./scripts
COPY src ./src
RUN node scripts/prepare.js

FROM nginx:stable-alpine
# Browsers check for a new version on every visit, so an update shows up right away
RUN echo 'expires -1;' > /etc/nginx/conf.d/gleep.conf
COPY --from=build /gleep/app/web /usr/share/nginx/html
