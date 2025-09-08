# Justfile for Common Repository Functions

build:
    @echo "Building Docker image..."
    docker compose build

# Start the Docker container
up:
    @echo "Starting services..."
    docker compose up -d

# Stop the Docker container
down:
    @echo "Stopping services..."
    docker compose down
