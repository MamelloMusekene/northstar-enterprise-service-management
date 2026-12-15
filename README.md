# Northstar — Enterprise Service Management Platform

Northstar is a full-stack IT service management (ITSM) portfolio application built with React, TypeScript, Node.js, Express and SQLite. It demonstrates service-desk workflows, role-based access, operational governance and a polished employee/support workspace.

> **Repository setup note:** the GitHub repository currently contains its project documentation and deployment scaffolding. The full application source archive still needs to be added to this repository before it can be built or deployed. Do not connect this repository to DigitalOcean for deployment yet. The complete source package is available in the Northstar V3 project ZIP.

## Features in the V3 application
- Incident and service-request management, queues, priorities, statuses, SLAs and team/agent assignment.
- Internal notes, requester-visible updates, watchers, escalation history and audit events.
- Ticket deletion requests, manager approval/rejection, recycle bin, restore and administrator-only permanent deletion.
- Service catalogue, IT asset register, problem and change management.
- Knowledge base search and suggested articles; customer satisfaction feedback.
- Dashboards, SLA watchlist, workload/service reports and CSV export.
- Global search (Ctrl+K / Cmd+K), user/permission administration and workflow rules.
- Per-user theme, accent colour, layout density, landing page, sidebar and dashboard preferences.
- Password hashing, sign-in throttling, session expiry and role-based permissions.

## Technology
- Frontend: React, TypeScript, Vite, Recharts and Lucide icons.
- Backend: Node.js, Express and JWT authentication.
- Database: SQLite via better-sqlite3.
- Deployment target: Docker on a DigitalOcean Droplet with a persistent Docker volume.

## Portfolio demo
| Email | Password | Role |
|---|---|---|
| showcase@northstar.demo | NorthstarShowcase!2026 | Service Desk Manager |

This is a shared, mutable demo account. All seeded identities and records are fictional. Do not enter real personal, employee, customer, asset or confidential company information.

## DigitalOcean deployment
The V3 application uses SQLite. Deploy on an Ubuntu Droplet with Docker Compose and retain the named volume `northstar-data`; do not use an ephemeral container filesystem and assume data persists.

Once the complete source tree has been added:
1. Create an Ubuntu LTS Droplet and install Docker Engine plus the Docker Compose plugin.
2. Clone this repository and enter its root directory.
3. Copy `.env.example` to `.env` and set a unique random `JWT_SECRET`. Never commit `.env`.
4. Run `docker compose up -d --build`.
5. Test `http://DROPLET_IP:4000/api/health`, then open `http://DROPLET_IP:4000`.
6. Configure a domain and HTTPS reverse proxy before sharing the site publicly.
7. Restart the container and verify records persist. Back up the `northstar-data` volume.

Do not run `docker compose down -v` during routine updates because `-v` removes the database volume. Detailed instructions: [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md).

## Demo limitations
- In-app notifications work; actual email delivery requires an email provider and credentials.
- SLA targets are illustrative calendar-hour targets, not contractual business-hours SLAs.
- MFA and self-service password-reset email flows are not included.
- This is a portfolio demonstration, not a production enterprise service. Real organisational use requires managed database hosting, backups/retention, email delivery, HTTPS, monitoring and a formal security review.

## Scripts
- `npm run dev` — frontend and backend development servers.
- `npm run build` — TypeScript check and frontend production build.
- `npm start` — production Express server.
- `npm run check:server` — syntax-check backend JavaScript.
