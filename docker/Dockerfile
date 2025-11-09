ARG VERSION

FROM eclipse-temurin:21 AS jre-build
MAINTAINER Dmitry Korobkov <xdk6v@mail.ru>

ARG VERSION
WORKDIR /build

RUN \
set -e; \
apt-get update; \
apt-get install -y \
  git \
  maven; \
echo "done";

ENV BASE_URL https://github.com/eclipse-leshan/leshan/archive
ADD ${BASE_URL}/refs/tags/leshan-${VERSION}.tar.gz leshan-${VERSION}.tar.gz

RUN \
set -e; \
tar xzf *.tar.gz; \
rm -rf *.tar.gz; \
ln -sfT leshan-* leshan; \
echo "done";

RUN \
set -e; \
cd ./leshan; \
mvn clean install \
  -pl leshan-demo-server,leshan-demo-bsserver \
  -DskipTests; \
echo "done";

RUN \
set -e; \
cd /build; \
find . -name leshan-*.jar -ls; \
echo "done";

# ----------------------------------------
FROM eclipse-temurin:21-alpine
MAINTAINER Dmitry Korobkov <xdk6v@mail.ru>

WORKDIR /opt/leshan
ENV PATH="$PATH:/opt/leshan"

RUN \
set -e; \
adduser --system --home /opt/leshan --shell /sbin/nologin --no-create-home leshan; \
echo "done";

ENV BUILD_DIR /build/leshan
COPY --from=jre-build \
  ${BUILD_DIR}/leshan-demo-server/target/leshan-demo-server-*-jar-with-dependencies.jar leshan-server.jar
COPY --from=jre-build \
  ${BUILD_DIR}/leshan-demo-bsserver/target/leshan-demo-bsserver-*-jar-with-dependencies.jar leshan-bsserver.jar

COPY entrypoint.sh .
RUN chmod +x *.sh

EXPOSE 5683 5684 8080 8443
ENTRYPOINT ["entrypoint.sh"]
