# Instalar dependencias de node 
FROM node:20-alpine3.20 AS deps 
# Check https://github.com/nodejs/docker-node/tree/b4117f9333da4138b03a546ec926ef50a31506c3#nodealpine to understand why libc6-compat might be needed.
RUN apk add --no-cache libc6-compat
# Si no existe la carpeta app, la crea
WORKDIR /app
# Copiar los archivos de definición de dependencias a la raiz de la app
COPY package.json yarn.lock ./
# Instalar las dependencias del package.json
RUN yarn install --frozen-lockfile

# Build the app with cache dependencies
FROM node:20-alpine3.20 AS builder
# Si no existe la carpeta app, la crea
WORKDIR /app
# Copiar las dependencias instaladas en el paso anterior a la carpeta ./node_modules
COPY --from=deps /app/node_modules ./node_modules
# Copiar el resto de archivos de 03-pokedex a la carpeta app
COPY . .
# Compilar la app
RUN yarn build


# Production image, copy all the files and run next
FROM node:20-alpine3.20 AS runner
# Si no existe la carpeta app, la crea
WORKDIR /usr/src/app
# Copiar los archivos de definición de dependencias a la raiz de la app
COPY package.json yarn.lock ./
# Instalar solo las dependencias de producción
RUN yarn install --prod
# Copiar el build de la app
COPY --from=builder /app/dist ./dist

# # Copiar el directorio y su contenido
# RUN mkdir -p ./pokedex

# COPY --from=builder ./app/dist/ ./app
# COPY ./.env ./app/.env

# # Dar permiso para ejecutar la applicación
# RUN adduser --disabled-password pokeuser
# RUN chown -R pokeuser:pokeuser ./pokedex
# USER pokeuser

# EXPOSE 3000
# Iniciar la app
CMD [ "node","dist/main" ]