# Northstar V3 — practical testing checklist

Use the shared Portfolio Demo account for the main workflow walkthrough. Use additional role accounts only in local development.

## Login and workspace
- [ ] Sign in with showcase@northstar.demo / NorthstarShowcase!2026.
- [ ] Confirm manager navigation and open the profile menu/sign out.
- [ ] Change theme, accent, density and sidebar preference; refresh and confirm persistence.
- [ ] On a narrow browser width, open the sidebar, click outside it and test Escape.
- [ ] Use Ctrl+K / Cmd+K to search for a ticket, person, asset and article.

## Tickets and assignments
- [ ] Create an incident and a service request.
- [ ] Assign a ticket, change priority/status and confirm the activity timeline.
- [ ] Add a public update and an internal note; verify employees cannot see internal notes.
- [ ] Add/remove a watcher and escalate a ticket with a reason.
- [ ] Resolve a ticket and submit customer satisfaction feedback as the requester.

## Deletion approval and recovery
- [ ] As an employee, request deletion of a ticket.
- [ ] As a manager, reject one request and verify the ticket remains active.
- [ ] Approve another request and confirm it moves to the Recycle Bin.
- [ ] Restore the archived ticket.
- [ ] Verify direct archive permissions and that users cannot approve their own request.
- [ ] Permanent deletion is administrator-only and irreversible; use only disposable sample data.

## Service-management modules
- [ ] Register/edit an IT asset and check assignment and warranty.
- [ ] Submit a Service Catalogue request.
- [ ] Create a problem and link related tickets.
- [ ] Submit a change with a rollback plan; approve/reject as a different manager/admin.
- [ ] Search a Knowledge Base article and submit article feedback.
- [ ] Check SLA watchlist and analytics; export CSV.
- [ ] As administrator, review audit history and automation rules.

## Public demo readiness
- [ ] Check /api/health.
- [ ] Sign in with the Portfolio Demo account.
- [ ] Test ticket creation, update, deletion request and approval centre.
- [ ] Restart/redeploy and verify changes persist.
- [ ] Never enter real personal, company, customer or confidential information.
