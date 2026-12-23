# Officiële Mealie met een AH-knop op de boodschappenlijst.
# Alleen de schermen (frontend) worden vervangen; backend en database blijven ongewijzigd.
ARG MEALIE_VERSION=v3.33.0

FROM --platform=$BUILDPLATFORM node:26 AS frontend
ARG MEALIE_VERSION
RUN npm install --global pnpm@12.27.0
RUN git clone --depth 1 --branch "$MEALIE_VERSION" https://github.com/mealie-recipes/mealie.git /mealie
WORKDIR /mealie
COPY ah-mandje.patch in-bezit.patch bedragen.patch verpakkingen.patch prijsblok.patch /tmp/
RUN git apply --verbose /tmp/ah-mandje.patch /tmp/in-bezit.patch /tmp/bedragen.patch /tmp/verpakkingen.patch /tmp/prijsblok.patch
WORKDIR /mealie/frontend
RUN pnpm clean-install && pnpm nuxt prepare
RUN pnpm vitest --watch=false app/composables/shopping-list-page
RUN pnpm generate

FROM ghcr.io/mealie-recipes/mealie:${MEALIE_VERSION}
ENV STATIC_FILES=/opt/mealie-ah/frontend
COPY --from=frontend /mealie/frontend/.output/public /opt/mealie-ah/frontend
