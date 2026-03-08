FROM python:3.12-slim

# Install uv from official image
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/uv

# Set the working directory
WORKDIR /app

# Copy dependency files
COPY pyproject.toml uv.lock ./

# Install dependencies into the local .venv
RUN uv sync --frozen --no-dev

# Copy the rest of the application code
COPY . .

# Cloud Run sets the PORT environment variable natively
ENV PORT=8080

# Expose the port
EXPOSE $PORT

# Run the weather server using uv
CMD ["uv", "run", "weather.py"]