# Build from the project root with:
# docker build -f edu_chat_server/Dockerfile .

# Build stage
FROM dart:3.12.2 AS build

# Create a minimal workspace that preserves locked server dependency versions.
WORKDIR /app
COPY pubspec.lock .
COPY edu_chat_server edu_chat_server
RUN printf '%s\n' \
  'name: _' \
  'environment:' \
  '  sdk: ^3.12.2' \
  'workspace:' \
  '  - edu_chat_server' \
  > pubspec.yaml
RUN dart pub get

# Compile the server executable.
WORKDIR /app/edu_chat_server
RUN dart build cli --target bin/main.dart --output build
RUN mv build/bundle/bin/main build/bundle/bin/server

# Add a fallback for the copy of possibly missing directories.
RUN mkdir -p config web migrations

# Final stage
FROM alpine:latest
WORKDIR /app

# Environment variables
ENV runmode=production
ENV serverid=default
ENV logging=normal
ENV role=monolith

# Copy runtime dependencies
COPY --from=build /runtime/ /

# Copy compiled server executable and native libraries
COPY --from=build /app/edu_chat_server/build/bundle/ ./

# Copy configuration files and resources
COPY --from=build /app/edu_chat_server/config/ config/
COPY --from=build /app/edu_chat_server/web/ web/
COPY --from=build /app/edu_chat_server/migrations/ migrations/

# This file is required to enable the endpoint log filter in Insights.
COPY --from=build /app/edu_chat_server/lib/src/generated/protocol.yaml lib/src/generated/protocol.yaml

# Expose ports
EXPOSE 8080
EXPOSE 8081
EXPOSE 8082

# Define the entrypoint command.
#
# Hosting platforms (Render, Koyeb, Cloud Run...) publish a single port through
# the $PORT variable, while Serverpod reads its ports from SERVERPOD_* env vars.
# We therefore forward $PORT to the API server and keep the insights/web ports
# internal. Public host is taken from the platform when it exposes one.
#
# --apply-migrations runs the pending migrations from ./migrations before the
# server starts accepting requests, so a fresh database is created on first boot.
ENTRYPOINT export SERVERPOD_API_SERVER_PORT="${PORT:-${SERVERPOD_API_SERVER_PORT:-8080}}"; \
  export SERVERPOD_API_SERVER_PUBLIC_HOST="${SERVERPOD_API_SERVER_PUBLIC_HOST:-${RENDER_EXTERNAL_HOSTNAME:-localhost}}"; \
  export SERVERPOD_API_SERVER_PUBLIC_PORT="${SERVERPOD_API_SERVER_PUBLIC_PORT:-443}"; \
  export SERVERPOD_API_SERVER_PUBLIC_SCHEME="${SERVERPOD_API_SERVER_PUBLIC_SCHEME:-https}"; \
  exec ./bin/server --mode="$runmode" --server-id="$serverid" --logging="$logging" --role="$role" --apply-migrations
