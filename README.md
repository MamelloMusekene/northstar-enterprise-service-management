# Northstar — Enterprise Service Management Platform

Northstar is a full-stack IT service management (ITSM) portfolio application. It demonstrates service-desk workflows, operational governance, role-based access and a polished employee/support workspace.

## Features
- Incident and service-request management, ticket queues, priorities, statuses, SLAs and team/agent assignment.
- Internal notes, requester-visible updates, ticket watchers, escalation history and audit events.
- Ticket deletion requests, manager approval/rejection, recycle bin, restore and administrator-only permanent deletion.
- Service catalogue, IT asset register, problem management and change management.
- Knowledge base with search and suggested articles; customer satisfaction feedback.
- Dashboards, SLA watchlist, workload/service reports and CSV export.
- Global search (Ctrl+K / Cmd+K), user/permission administration and configurable workflow rules.
- Per-user theme, accent colour, layout density, landing page, sidebar and dashboard preferences.
- Responsive navigation, password hashing, sign-in throttling, session expiry and role-based permissions.

The interface uses restrained transitions rather than a constantly moving background.

## Technology
- Frontend: React, TypeScript, Vite, Recharts and Lucide icons.
- Backend: Node.js, Express and JWT authentication.
- Database: SQLite via better-sqlite3.
- Deployment: Docker on a DigitalOcean Droplet with a persistent Docker volume.

## Run locally (Windows / PowerShell)
Install Node.js 20 or newer. Open PowerShell in the cloned repository folder (the folder containing root package.json) and run:

```powershell
npm install
npm run dev
```

Open http://localhost:5173. Vite proxies /api requests to Express on port 4000.

For a production build:
```powershell
npm run build
npm start
```
Then open http://localhost:4000.

## Public portfolio demo
| Account | Email | Password | Role |
|---|---|---|---|
| Northstar Portfolio Demo | showcase@northstar.demo | NorthstarShowcase!2026 | Service Desk Manager |

This shared account lets portfolio visitors explore the demonstration workflows. It does not have administrator-only permissions. All seeded people and records are fictional. Do not enter real personal, employee, customer, asset or confidential company information into a public demo. The shared demo workspace is mutable.

## DigitalOcean deployment
This version uses SQLite. Deploy it on a DigitalOcean Droplet with Docker Compose and retain the named volume northstar-data; do not use an ephemeral container filesystem and assume data will persist.

1. Create an Ubuntu LTS Droplet and install Docker Engine plus the Docker Compose plugin.
2. Clone this repository and open the repository root.
3. Create a .env file containing a unique long random JWT_SECRET. Never commit .env.
4. Run `docker compose up -d --build`.
5. For initial testing, open TCP port 4000 and visit http://DROPLET_IP:4000/api/health.
6. Configure a domain and HTTPS reverse proxy before sharing the site publicly.
7. Sign in with the Portfolio Demo account and test ticket creation, updates and approvals.
8. Restart the container and verify records persist. Keep and back up the northstar-data volume.

Generate a secret on the server with `openssl rand -hex 48`. The Compose file mounts the persistent volume at /var/data and stores SQLite at /var/data/northstar.db. Do not run `docker compose down -v` during routine updates because it removes the data volume.

See [DigitalOcean Droplets](https://docs.digitalocean.com/products/droplets/), [Docker Ubuntu installation](https://docs.docker.com/engine/install/ubuntu/) and [Docker Compose](https://docs.docker.com/compose/). Detailed instructions are in [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md).

## Demo limitations
- In-app notifications work; actual email delivery requires an email provider and credentials.
- SLA targets are illustrative calendar-hour targets, not a contractual business-hours SLA.
- Some catalogue services create a tracked service ticket rather than bespoke per-item approval routing.
- MFA and self-service password-reset email flows are not included.
- This is a portfolio demonstration, not a production enterprise service. Real organisational use requires managed database hosting, backups/retention, email delivery, HTTPS, monitoring and a formal security review.

## Scripts
```powershell
npm run dev          # frontend + backend development servers
npm run build        # TypeScript check and frontend production build
npm start            # production Express server
npm run check:server # syntax-check backend JavaScript
```
