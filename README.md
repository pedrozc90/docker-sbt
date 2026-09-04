# docker-sbt

A minimal Java + Sbt image based on eclipse-temurin (ubuntu jammy)

## Support

-   sbt **0.13.15**
-   Java 8u482 (temurin)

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

## License

Please, see [LICENSE](./LICENSE) file
