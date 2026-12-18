FROM node:22-slim

RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*
RUN curl -LsSf https://astral.sh/uv/install.sh | sh
ENV PATH="/root/.local/bin:$PATH"

RUN npm install -g supergateway

RUN uvx --from elevenlabs-mcp python -c "print('cached')" || true

EXPOSE 8000

CMD ["sh", "-c", "supergateway --stdio 'uvx elevenlabs-mcp' --port ${PORT:-8000} --cors"]