# latr-reference

Self-hostable reference deployment of the **L@tr.link gateway** — an HTTP service that handles OAuth client metadata, registered client API keys, and PDS write-through for `com.latr.saved.*` records.

This repo is extracted from the [latr-link](https://github.com/Stygian-Tech/latr-link) monorepo for operators who want a standalone gateway without the full web app workspace.

## Prerequisites

- Swift 6.0+ (macOS 14+ or Linux with Swift toolchain)
- Sibling checkout of **[latr-kit](https://github.com/Stygian-Tech/latr-kit)** at `../latr-kit` (Swift package with shared record workflows)
- Optional: [Fly.io CLI](https://fly.io/docs/flyctl/) for remote deployment

## Quick start

```bash
# Clone both repos side by side:
#   stygian-tech/
#     latr-kit/
#     latr-reference/

bash scripts/bootstrap.sh   # verify latr-kit sibling + Swift toolchain
cp .env.example .env        # edit as needed
bash scripts/dev.sh         # swift run LatrGateway on :8080
```

Health check: `curl http://127.0.0.1:8080/health`

## Configuration

Copy `.env.example` to `.env` and export variables before running locally:

```bash
export $(grep -v '^#' .env | xargs)
swift run LatrGateway
```

Key settings:

| Variable | Purpose |
|----------|---------|
| `APP_ENV` | `local`, `dev`, or `prod` — controls default auth strictness |
| `OAUTH_PUBLIC_ORIGIN` | SPA origin for OAuth redirect URIs |
| `LATR_GATEWAY_CLIENT_API_KEYS` | Bootstrap `client-id=secret` pairs |
| `LATR_GATEWAY_CLIENT_REGISTRY_PATH` | Persisted client registry (mount a volume in prod) |

See `.env.example` for the full list.

## Docker

```bash
bash prepare-docker.sh   # stages ../latr-kit into vendor/
docker build -t latr-gateway .
docker run --rm -p 8080:8080 --env-file .env latr-gateway
```

## Fly.io

```bash
bash deploy.sh dev    # latr-reference-dev
bash deploy.sh main   # latr-reference-prod
```

Set Fly secrets for production auth (`LATR_GATEWAY_CLIENT_REGISTRATION_SECRET`, client API keys, OAuth allowlist).

## Scripts

| Script | Description |
|--------|-------------|
| `scripts/bootstrap.sh` | First-run setup checks |
| `scripts/dev.sh` | Run gateway locally |
| `scripts/check.sh` | Build + test (CI equivalent) |
| `scripts/doctor.sh` | Diagnose common setup issues |

## License

MIT — see [LICENSE](LICENSE).
