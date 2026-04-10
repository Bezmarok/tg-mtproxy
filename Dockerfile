FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    git \
    curl \
    build-essential \
    libssl-dev \
    zlib1g-dev \
    xxd \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt

RUN git clone https://github.com/TelegramMessenger/MTProxy.git && \
    cd MTProxy && \
    make

WORKDIR /opt/MTProxy/objs/bin

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 8443

CMD ["/start.sh"]
