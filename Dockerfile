# Multi-stage Dockerfile template
# Customize based on your chosen technology stack

# Uncomment the section for your stack and modify as needed

# ============================================================================
# Node.js Example
# ============================================================================
# FROM node:18-alpine AS builder
# WORKDIR /app
# COPY package*.json ./
# RUN npm ci --only=production
# COPY . .
# RUN npm run build

# FROM node:18-alpine
# WORKDIR /app
# COPY --from=builder /app/node_modules ./node_modules
# COPY --from=builder /app/dist ./dist
# COPY package*.json ./
# EXPOSE 3000
# CMD ["node", "dist/index.js"]

# ============================================================================
# Python Example
# ============================================================================
# FROM python:3.11-slim AS builder
# WORKDIR /app
# COPY requirements.txt .
# RUN pip install --no-cache-dir -r requirements.txt

# FROM python:3.11-slim
# WORKDIR /app
# COPY --from=builder /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
# COPY src/ ./src/
# EXPOSE 8000
# CMD ["python", "src/main.py"]

# ============================================================================
# Go Example
# ============================================================================
# FROM golang:1.21-alpine AS builder
# WORKDIR /app
# COPY go.mod go.sum ./
# RUN go mod download
# COPY . .
# RUN CGO_ENABLED=0 GOOS=linux go build -o /app/main

# FROM alpine:latest
# RUN apk --no-cache add ca-certificates
# WORKDIR /root/
# COPY --from=builder /app/main .
# EXPOSE 8080
# CMD ["./main"]

# ============================================================================
# Java Example
# ============================================================================
# FROM maven:3.9-eclipse-temurin-17 AS builder
# WORKDIR /app
# COPY pom.xml .
# RUN mvn dependency:go-offline
# COPY src ./src
# RUN mvn package -DskipTests

# FROM eclipse-temurin:17-jre-alpine
# WORKDIR /app
# COPY --from=builder /app/target/*.jar app.jar
# EXPOSE 8080
# CMD ["java", "-jar", "app.jar"]

# ============================================================================
# Rust Example
# ============================================================================
# FROM rust:1.74-alpine AS builder
# WORKDIR /app
# COPY Cargo.toml Cargo.lock ./
# COPY src ./src
# RUN cargo build --release

# FROM alpine:latest
# RUN apk --no-cache add ca-certificates
# WORKDIR /root/
# COPY --from=builder /app/target/release/noname .
# EXPOSE 8080
# CMD ["./noname"]

# ============================================================================
# Generic Template
# ============================================================================
FROM alpine:latest

# Install any required packages
RUN apk --no-cache add ca-certificates

WORKDIR /app

# Copy your application files
COPY . .

# Expose port (customize as needed)
EXPOSE 8080

# Run your application (customize as needed)
CMD ["echo", "Configure this Dockerfile for your stack"]
