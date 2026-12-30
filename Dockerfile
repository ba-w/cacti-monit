FROM debian:trixie-slim

ARG MONIT_VERSION

RUN test -n "${MONIT_VERSION}" && \
    apt-get update && \
    apt-get install -y wget openssh-client && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /tmp
RUN wget https://mmonit.com/monit/dist/binary/${MONIT_VERSION}/monit-${MONIT_VERSION}-linux-x64.tar.gz && \
    tar zxvf monit-${MONIT_VERSION}-linux-x64.tar.gz && \
    cp monit-${MONIT_VERSION}/bin/monit /usr/local/bin/ && \
    rm -rf monit-${MONIT_VERSION}

EXPOSE 2812

ENTRYPOINT ["/usr/local/bin/monit", "-I", "-c", "/etc/monit/monitrc"]
