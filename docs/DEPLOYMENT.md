# Northstar — DigitalOcean deployment guide

## Architecture
This release uses SQLite (better-sqlite3). Deploy it on a DigitalOcean Droplet with Docker Compose and retain the named volume northstar-data. Do not deploy this SQLite configuration to an ephemeral container filesystem and assume data will persist.

## 1. Create a Droplet
Create an Ubuntu LTS Droplet. Use SSH keys, keep the OS updated and configure the firewall to allow SSH. Port 4000 can be opened temporarily for initial smoke testing; configure HTTP/HTTPS for public access after setting up a reverse proxy.

## 2. Install Docker
Follow the official [Docker Engine installation for Ubuntu](https://docs.docker.com/engine/install/ubuntu/), including the Docker Compose plugin.

## 3. Clone the project
```bash
git clone https://github.com/MamelloMusekene/northstar-enterprise-service-management.git
cd northstar-enterprise-service-management
```

## 4. Configure the JWT secret
Create a .env file in the repository root:
```dotenv
JWT_SECRET=replace-this-with-a-long-random-secret
```
Generate a value on the server (for example, `openssl rand -hex 48`). Never commit or share this value. The .env file is excluded by .gitignore.

## 5. Build and launch
```bash
docker compose up -d --build
docker compose ps
docker compose logs -f northstar
```
The application listens on port 4000. Check `http://DROPLET_IP:4000/api/health`, then open `http://DROPLET_IP:4000`.

## 6. Configure HTTPS
Point a domain to the Droplet and configure Caddy or Nginx with a valid TLS certificate. Expose HTTPS (443) publicly; avoid leaving the direct app port open once the reverse proxy is working.

## 7. Persistence and updates
The Compose file mounts northstar-data at /var/data; SQLite is stored at /var/data/northstar.db. Do not run `docker compose down -v` during routine updates because -v removes the named data volume.

```bash
git pull
docker compose up -d --build
```
Back up the database volume regularly and test restores.

## 8. Smoke test
1. /api/health returns a healthy response.
2. The Portfolio Demo account can sign in.
3. Create a ticket, assign it, add an update and change its status.
4. Test the approval centre and recycle-bin flow.
5. Restart the service and verify the ticket remains.
6. Confirm HTTPS works before sharing the URL.

## Demo safety
The public demo account is shared and mutable. All seeded identities and records are fictional. Never enter real personal, employee, customer, asset or confidential information.

## Production note
Northstar is a portfolio project. Before real organisational use, migrate to managed PostgreSQL, implement backups and retention, configure real email delivery, review authentication/authorisation, configure monitoring and complete security testing.
