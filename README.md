# Interview: Deploy to GCP

A minimal web server packaged as a Docker container. Your task is to deploy it to GCP so that it is accessible from the public internet.

**GCP Project:** `infra-interview-0232`

## The Application

A Python (FastAPI) server with a single endpoint:

```
GET /health  →  {"status": "ok"}
```

The server listens on port **8000** by default, and respects the `PORT` environment variable.

## Setup

Run the setup script to configure Docker authentication for the GCP Artifact Registry:

```bash
./setup
```

To also set the active GCP project and quota project:

```bash
./setup --configure-gcloud
```

The script will warn if `gcloud`, `terraform`, `docker`, or `uv` are not installed. A [mise](https://mise.jdx.dev/) configuration is included if you'd like to use it to manage tool versions.

## Local Development

Requires [uv](https://docs.astral.sh/uv/).

```bash
uv sync
uv run fastapi dev main.py
```

## Docker

```bash
docker build -t interview .
docker run -p 8000:8000 interview
```

Verify it works:

```bash
curl http://localhost:8000/health
```

The image has been pushed to:

```
us-central1-docker.pkg.dev/infra-interview-0232/interview/server
```

## Infrastructure

A basic Terraform skeleton is provided in `terraform/`. It includes the backend configuration (GCS state bucket) and the Google provider — you'll need to add the resource definitions.

## Resources

A Cloud Storage bucket called `expo-infra-interview-artifacts` has been created in case you would like to use it.

## Task

Deploy this application to GCP so that `GET /health` returns `{"status": "ok"}` from a public URL.

### Requirements

- The service must be accessible from the public internet
- Use any GCP service(s) you see fit
- Be prepared to discuss your choices and trade-offs

### Success Criteria

```bash
curl http(s)://<your-public-url>/health
# {"status":"ok"}
```
