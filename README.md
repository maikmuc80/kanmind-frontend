# KanMind Frontend (portfolio deployment)

> Developed as part of the Developer Akademie GmbH advanced training program.

Vanilla JavaScript frontend for **KanMind**, a Kanban board app. The frontend was provided by
Developer Akademie GmbH; the backend ([maikmuc80/kanmind-backend](https://github.com/maikmuc80/kanmind-backend))
is my own work.

Live demo: **https://kanmind.maik-radke.de** (guest login or own test accounts with fictitious emails).

## Changes to the original frontend

- `shared/js/config.js`: the API runs on the same domain (`/api/`).
- Chart.js is served from `assets/vendor/` instead of a CDN (no third-party requests).
- Footer with the attribution required by the license.
- Imprint and privacy policy with real content for the public demo.
- Deployment files: `Dockerfile`, `docker-compose.yml`, `deploy/nginx/`.

## Run locally

1. Start the backend (see its README) on `http://127.0.0.1:8000`.
2. In `shared/js/config.js` set `API_BASE_URL` to `'http://127.0.0.1:8000/api/'`.
3. Open `index.html` with the VS Code **Live Server** extension (port 5500).

## Deployment

`docker-compose.yml` builds two services:

- **backend** straight from the backend repository (gunicorn, SQLite on the volume `kanmind-data`)
- **web**: nginx serves this frontend and forwards `/api/`, `/admin/` and `/static/` to the backend

Required environment variables: `SECRET_KEY`, `ALLOWED_HOSTS`, `CSRF_TRUSTED_ORIGINS`.
Registration is open (`REGISTRATION_OPEN=True`); the guest user is created on start.

## License

The frontend and its assets are licensed by Developer Akademie GmbH under the
"Developer Akademie Learning License (Non-commercial)", see [LICENSE.md](LICENSE.md).
Chart.js is MIT licensed, see `assets/vendor/chart.js-LICENSE.md`.
