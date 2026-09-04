FROM eclipse-temurin:8u482-b08-jdk-jammy AS build

ENV SBT_VERSION=0.13.15
ENV SBT_HOME="/usr/local/sbt"
ENV SBT_SHA256="b6e073d7c201741dcca92cfdd1dd3cd76c42a47dc9d8c8ead8df7117deed7aef"
ENV DEBIAN_FRONTEND=noninteractive

# create a dedicated group and user
RUN groupadd -g 1000 runner \
    && useradd -u 1000 -g runner -s /bin/bash -m runner

# install tools and dependecies
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl wget tar \
    && rm -rf /var/lib/apt/lists/*

# install sbt
RUN mkdir -vp "${SBT_HOME}" \
    && wget --inet4-only "https://github.com/sbt/sbt/releases/download/v${SBT_VERSION}/sbt-${SBT_VERSION}.tgz" \
    && echo "${SBT_SHA256}  sbt-${SBT_VERSION}.tgz" | sha256sum -c - \
    && tar -zxvf "sbt-${SBT_VERSION}.tgz" -C "${SBT_HOME}" --strip-components=1 \
    && rm -rf "sbt-${SBT_VERSION}.tgz" \
    && ln -sf "${SBT_HOME}/bin/sbt" "/usr/bin/sbt" \
    && sbt sbtVersion

WORKDIR /home/runner

USER runner
