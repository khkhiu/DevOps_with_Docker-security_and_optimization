# Exercise 3.1: Your pipeline

Deployment pipeline for a simple Node.js/Express app.

## Files

- [GitHub Actions workflow](../.github/workflows/release-express-app.yaml): builds the image and pushes it to Docker Hub on every push to `main`
- [docker-compose.yaml](docker-compose.yaml): starts the Express app and Watchtower
- [Dockerfile](Dockerfile) and [index.js](index.js): the app
- [Image on Docker Hub](https://hub.docker.com/repository/docker/khkhiu/express-app/general)

## How it works

1. A push to `main` triggers the workflow.
2. The workflow builds the image and pushes it to Docker Hub as `khkhiu/express-app:latest`.
3. Watchtower checks Docker Hub every 60 seconds and restarts the app when there is a new image. It only watches the `express-app` container.

## Running it

```bash
docker compose up -d
```

The app is then available at http://localhost:8080.
