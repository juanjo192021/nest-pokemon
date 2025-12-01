<p align="center">
  <a href="http://nestjs.com/" target="blank"><img src="https://nestjs.com/img/logo-small.svg" width="120" alt="Nest Logo" /></a>
</p>

#📌 Nest Pokémon – Pokedex API

Un proyecto desarrollado con NestJS que implementa un CRUD de Pokémon utilizando MongoDB 5 como base de datos, levantada en contenedores con Docker. Incluye semillas de datos desde la API pública de Pokémon y validación de DTOs para garantizar integridad en las operaciones.

## ✨ Características

- CRUD completo de Pokémon

- Base de datos MongoDB 5 en Docker

- Semilla automática desde la API de Pokémon

- Validación y transformación de DTOs con class-validator y class-transformer

- Configuración de variables de entorno con joi

- Ejemplo práctico de integración de MongoDB con NestJS

## Description

[Nest](https://github.com/nestjs/nest) framework TypeScript starter repository.

1. Clonar el repositorio
2. Ejecutar
```
yarn install
```
3. Tener NEST CLI instalado
```
npm i -g @nestjs/cli
```
4. Levantar la base de datos
```
docker-compose up -d
```
5. Clonar el archivo __.env.template__ y renombrar la copia a __.env__

6. Llenar las variables de entorno en el ```.env```

7. Ejecutar la aplicación en dev:
```
yarn start:dev
```
8. Reconstruir la base de datos con la semilla
```
http://localhost:3000/api/v2/seed
```
9. Para generar la imagen de la aplicación, ejecutar los siguientes comandos que se encuentran en la url
```
https://gist.github.com/Klerith/e7861738c93712840ab3a38674843490
```

## Stack usado

* MongoDB
* Nest

## Instalaciones de paquetes extras

Para servir contenido estático (crear directorio public):

```bash
$ npm i @nestjs/serve-static
```

Para la integración de Mongo con Nest:

```bash
$ npm i @nestjs/mongoose mongoose
```

Para realizar validacion y tranformaciones cuando usemos los dtos

```bash
$ npm i class-validator class-transformer
```

Para consumir la api de pokemons e insertar data como seed

```bash
$ npm i axios
```

Para validacion de esquema de los archivos .env

```bash
$ npm i joi
```
