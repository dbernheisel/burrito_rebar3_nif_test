FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends libusb-1.0-0 && rm -rf /var/lib/apt/lists/*
COPY burrito_out/jiffy_app_linux_amd64 /app/jiffy_app
RUN chmod +x /app/jiffy_app
ENTRYPOINT ["/app/jiffy_app"]
