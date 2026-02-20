# --- STAGE 1: Build ---
FROM ubuntu:22.04 AS builder
RUN apt-get update && apt-get install -y build-essential cmake

WORKDIR /app
COPY src/engine ./src/engine
# Ensure we build the fresh main.cpp
RUN mkdir -p src/engine/build && cd src/engine/build && \
    cmake .. && make

# --- STAGE 2: Runtime ---
FROM ubuntu:22.04
WORKDIR /app

# Copy only the compiled binary
COPY --from=builder /app/src/engine/build/sentinel_engine .

# Expose the networking port
EXPOSE 8080

# Run the engine directly
CMD ["./sentinel_engine"]