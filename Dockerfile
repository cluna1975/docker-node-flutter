# Stage 1: Build Flutter Web
FROM debian:latest AS flutter-build

RUN apt-get update && apt-get install -y \
    curl git unzip xz-utils zip libglu1-mesa \
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/flutter/flutter.git /flutter
ENV PATH="/flutter/bin:${PATH}"

RUN flutter doctor -v
RUN flutter channel stable
RUN flutter upgrade

WORKDIR /app/frontend
COPY frontend/pubspec.* ./
RUN flutter pub get

COPY frontend/ ./
RUN flutter build web --release

# Stage 2: Node.js Backend + Flutter Frontend
FROM node:18-alpine

WORKDIR /app

# Copy backend
COPY backend/package*.json ./
RUN npm ci --only=production

COPY backend/ ./

# Copy Flutter build from previous stage
COPY --from=flutter-build /app/frontend/build/web ./public

EXPOSE 3000

CMD ["node", "server.js"]
