# must be built from root
FROM python:alpine
ENV UV_COMPILE_BYTECODE=1

COPY --from=ghcr.io/astral-sh/uv:0.9.27@sha256:143b40f4ab56a780f43377604702107b5a35f83a4453daf1e4be691358718a6a /uv /uvx /bin/

WORKDIR /project

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-install-workspace

COPY . .
RUN uv sync --frozen --no-dev

CMD uv run --no-sync --no-cache fastapi run main.py --host 0.0.0.0 --port ${PORT:-8000}
