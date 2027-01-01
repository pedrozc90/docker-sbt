# glibc on purpose: alpine uses musl
# pinned by digest: dependabot cannot compare "8uNNN-bNN" tags
FROM eclipse-temurin:8-jdk-noble@sha256:91e7c8037c34c18acf7767e27bb936c803be3f42920a3627bcfb3e4c2782a6dc

ENV SBT_VERSION=0.13.15
ENV SBT_HOME="/usr/local/sbt"
ENV SBT_SHA256="b6e073d7c201741dcca92cfdd1dd3cd76c42a47dc9d8c8ead8df7117deed7aef"
ENV DEBIAN_FRONTEND=noninteractive

# create a dedicated group and user (ubuntu noble ships an "ubuntu" user that already takes uid/gid 1000)
RUN if id ubuntu > /dev/null 2>&1; then userdel ubuntu && rm -rf /home/ubuntu; fi \
    && groupadd -g 1000 runner \
    && useradd -u 1000 -g runner -s /bin/bash -m runner \
    && install -d -o runner -g runner /app

# install tools and dependecies
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates wget tar \
    && rm -rf /var/lib/apt/lists/*

# install sbt
RUN mkdir -vp "${SBT_HOME}" \
    && wget --inet4-only "https://github.com/sbt/sbt/releases/download/v${SBT_VERSION}/sbt-${SBT_VERSION}.tgz" \
    && echo "${SBT_SHA256}  sbt-${SBT_VERSION}.tgz" | sha256sum -c - \
    && tar -zxvf "sbt-${SBT_VERSION}.tgz" -C "${SBT_HOME}" --strip-components=1 \
    && rm -rf "sbt-${SBT_VERSION}.tgz" \
    && ln -sf "${SBT_HOME}/bin/sbt" "/usr/bin/sbt"

WORKDIR /home/runner

USER runner

# run as runner so the sbt caches are filled in /home/runner
RUN tmp="$(mktemp -d)" \
    && cd "${tmp}" \
    && sbt sbtVersion \
    && rm -rf "${tmp}"
