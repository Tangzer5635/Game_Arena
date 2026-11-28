# ---- Build du front React ----
FROM node:22-alpine AS build
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund

COPY . .
RUN npm run build

# ---- nginx : sert le front et relaie /api et /ws vers le backend ----
FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
# Retire les fins de ligne Windows (CRLF) si le depot a ete clone sous Windows.
RUN sed -i 's/\r$//' /etc/nginx/conf.d/default.conf

COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
