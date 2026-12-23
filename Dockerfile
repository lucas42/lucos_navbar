FROM node:26.15.1-alpine AS build

WORKDIR /
COPY package* ./

RUN npm ci

COPY assets ./assets
COPY *js ./

RUN npm run build

FROM scratch
COPY --from=build /lucos_navbar.js /