# Docker CI/CD Demo

Proyecto práctico para demostrar la construcción de una imagen Docker y la automatización de un pipeline CI/CD con GitHub Actions.

## Tecnologías

- Docker
- Nginx (Alpine)
- GitHub Actions
- GitHub Container Registry (GHCR)

## Estructura

- `Dockerfile`: define la imagen de la aplicación.
- `site/`: contiene la página HTML estática.
- `.github/workflows/docker.yml`: define el pipeline de integración y entrega continua.

## Ejecutar localmente

Construir la imagen:

```bash
docker build -t docker-ci-cd-demo .
```

Ejecutar el contenedor:

```bash
docker run --rm -d --name demo -p 8080:80 docker-ci-cd-demo
```

Abrir en el navegador:

```text
http://localhost:8080
```

Detener el contenedor:

```bash
docker stop demo
```

## Pipeline CI/CD

El workflow se ejecuta cuando se hace un push a `main` o se abre un pull request hacia `main`.

1. Descarga el código.
2. Construye la imagen Docker.
3. Ejecuta un contenedor.
4. Comprueba mediante HTTP que la página responda.
5. Si el evento es un push a `main` y las pruebas pasan, publica la imagen en GitHub Container Registry.

La imagen se publica con dos etiquetas:

- `latest`
- Los primeros siete caracteres del SHA del commit.

En los pull requests se ejecutan la construcción y las pruebas, pero no se publica la imagen.

## Publicación

El workflow utiliza `GITHUB_TOKEN`, proporcionado automáticamente por GitHub Actions, con permisos de lectura del repositorio y escritura de paquetes. No hace falta guardar un token personal como secreto.

La imagen publicada queda asociada al paquete del repositorio en GitHub Container Registry (GHCR).
