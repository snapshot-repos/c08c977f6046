FROM debian:bookworm-slim

# System packages only — apt-get is intentionally NOT a tracked install
# pattern, so the MT must not flag this Dockerfile even though `COPY . /app`
# happens before a RUN. There is no project dependency-install layer here.
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . /app

EXPOSE 8080
CMD ["/app/server.sh"]
