FROM debian:12-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends bash ca-certificates python3 \
    && rm -rf /var/lib/apt/lists/*

COPY artifacts/btcminer-sv2_0.1.1-7_amd64.deb /tmp/btcminer-sv2.deb
RUN test "$(dpkg --print-architecture)" = "amd64" \
    && test "$(dpkg-deb -f /tmp/btcminer-sv2.deb Architecture)" = "amd64" \
    && dpkg-deb -x /tmp/btcminer-sv2.deb / \
    && rm -f /tmp/btcminer-sv2.deb \
    && useradd --system --home-dir /var/lib/btcminer-sv2 --create-home \
        --shell /usr/sbin/nologin btcminer \
    && chown -R btcminer:btcminer /var/lib/btcminer-sv2

COPY entrypoint.sh /usr/local/bin/btcminer-sv2-entrypoint
RUN chmod 0755 /usr/local/bin/btcminer-sv2-entrypoint
COPY index.html /usr/share/btcminer-sv2/ui/index.html
COPY btcminer-sv2-lan-bridge /usr/lib/btcminer-sv2/btcminer-sv2-lan-bridge

ENV BTCMINER_BRIDGE_HOST=0.0.0.0 \
    BTCMINER_BRIDGE_PORT=8088 \
    BTCMINER_BRIDGE_ALLOWED_CLIENT_CIDRS=127.0.0.1/32,::1/128 \
    BTCMINER_BRIDGE_TELEMETRY_ALLOWED_CLIENT_CIDRS="" \
    BTCMINER_DEVICE_MODEL="Linux Docker x86_64"

USER btcminer
EXPOSE 8088/tcp
ENTRYPOINT ["/usr/local/bin/btcminer-sv2-entrypoint"]
