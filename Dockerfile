FROM alpine:3.20
ARG DUPLICACY_VERSION=3.2.5
RUN apk add --no-cache ca-certificates curl tzdata   && curl -fsSL -o /usr/local/bin/duplicacy "https://github.com/gilbertchen/duplicacy/releases/download/v${DUPLICACY_VERSION}/duplicacy_linux_x64_${DUPLICACY_VERSION}"   && chmod +x /usr/local/bin/duplicacy
ENTRYPOINT ["/bin/sh"]
