# syntax=docker/dockerfile:1.4
FROM python:3.10-slim

RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir "poetry==1.8.3"

WORKDIR /app
COPY pyproject.toml .

RUN poetry config virtualenvs.create false

RUN --mount=type=secret,id=gh_token \
    git config --global url."https://x-access-token:$(cat /run/secrets/gh_token)@github.com/".insteadOf "https://github.com/" && \
    poetry install --no-root --no-interaction && \
    git config --global --unset url."https://x-access-token:$(cat /run/secrets/gh_token)@github.com/".insteadOf

COPY . .

CMD ["python", "main.py"]
