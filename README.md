# docker-sbt

A minimal Java + Sbt image based on eclipse-temurin (ubuntu noble)

## Support

-   sbt **0.13.15**
-   Java 8 (temurin)
-   linux/amd64

## Usage

Build Java + Sbt application, like a play framework 2.3 application.

### Run

```bash
docker run -it --rm --name sbt pedrozc90/sbt:latest bash
```

### Dockerfile

```dockerfile
FROM pedrozc90/sbt:latest AS stage

WORKDIR /app

COPY --chown=runner:runner . .

RUN sbt compile

CMD ["sbt", "run"]
```

## Development

```bash
# list all commands
make help

# build the image and open a shell in it
make build run
```

## Release

Pushing a `v*` tag publishes the image to Docker Hub:

```bash
make release version=v1.1.1
```

The workflow needs two repository secrets, in **Settings > Secrets and variables > Actions**:

-   `DOCKERHUB_USERNAME`: Docker Hub username
-   `DOCKERHUB_TOKEN`: Docker Hub personal access token with **Read & Write**

## License

Please, see [LICENSE](./LICENSE) file
