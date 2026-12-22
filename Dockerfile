FROM node:26-alpine AS build

WORKDIR /
COPY package* ./

RUN npm ci

COPY assets ./assets
COPY *js ./

RUN npm run build

FROM scratch
COPY --from=build /lucos_navbar.js /