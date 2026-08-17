# METIS — Architecture & Functional Specification

**Document version:** 1.0  
**Status:** Initial Baseline — Draft for Architecture/Codex Review  
**Date:** August 16, 2026  
**Organization:** Master ConcessionAir (MCA)  
**Product:** METIS — Enterprise Service Management Platform  
**Classification:** Internal architecture and product document

---

## 0. Document Purpose

This document establishes the first formal specification of **METIS**, MCA's corporate **Enterprise Service Management (ESM)** platform. Its purpose is to convert discovery and conceptualization decisions into a versioned, auditable source of truth suitable for technical review by humans and engineering tools such as Codex.

METIS is not defined as a simple Help Desk. Its core must support service management, requests, incidents, problems, changes, maintenance windows, approvals, knowledge, automation, identity, assets, operational correlation, and communications, while still providing an extremely simple experience for business users who are not familiar with ITIL terminology or IT applications.

This document deliberately distinguishes among:

- **Accepted decisions:** part of the functional baseline.
- **Technical recommendations:** initial proposals that must become ADRs before they are considered frozen.
- **TBD items:** aspects not yet defined that do not block architecture work.

The project control philosophy will be:

> **Requirements → Architecture → ADR → Code → Tests → Documentation.**

No automated review may silently change a fundamental architectural decision. Codex proposals that alter invariants, security, data authority, or system responsibilities must be treated as explicit architecture changes and recorded through ADRs.

---

# 1. Executive Summary

METIS will be MCA's corporate Service Management platform. It will include a native, always-available **IT/AskIT Workspace** specialized in ITSM/ITIL, observability, and automation. Other departments will be able to create **additional Workspaces** that begin as simple ticketing systems and progressively enable optional capabilities without migrations or parallel products.

The IT Workspace will combine service management with operational context from **ARGUS**, **HERMES**, **Microsoft Entra ID**, and **Microsoft Intune**. Integrations with external authoritative sources will be **inbound/read-only**: METIS may ingest, correlate, and enrich information, but it must not create, modify, or delete users, groups, devices, or configurations in Entra, Intune, or other source platforms.

ARGUS will observe infrastructure and send events; HERMES will provide information within its DDNS/connectivity domain; Entra will provide identities and groups; Intune will provide managed-device information. METIS will interpret the business meaning of these data: who is affected, which service depends on which asset, who must respond, who must be notified, which SLA/OLA applies, and whether multiple symptoms belong to the same outage.

The METIS design must allow a disconnected iPad to remain only an observation when policy says it is non-critical, while the failure of a critical router may create an incident. If multiple routers across different stores at EWR fail at approximately the same time, METIS must be able to correlate the events, calculate the scope, and elevate them into a **Major Incident / Massive Outage** instead of flooding the Service Desk with redundant tickets.

The user experience will be based on **progressive disclosure**. ITIL complexity exists beneath the surface, but an end user should be able to describe what they need in everyday language. Ambiguous fields will provide clear contextual help through hover, focus, click, or tap, with keyboard and accessibility support.

---

# 2. Product Vision

## 2.1 Vision Statement

> **METIS will be MCA's corporate Service Management platform, capable of receiving human needs and system events, understanding their context, routing them into the appropriate process, coordinating owners and communications, measuring service commitments, and preserving knowledge and traceability.**

## 2.2 What METIS Must Solve

METIS must support, among other capabilities:

- Receiving requests from the portal, agents, APIs, and email.
- Allowing requests/incidents **On Behalf Of** another user.
- Identifying the user's **Immediate Supervisor** from Entra when available.
- Classifying and routing cases to resolver groups.
- Managing Incidents, Requests, Problems, Changes, and Maintenance Windows.
- Detecting and correlating outages from ARGUS events.
- Intelligently suppressing expected alerts during maintenance without hiding unexpected impact.
- Managing SLA/OLA and other configurable agreements using independent clocks.
- Providing self-service, Knowledge Base, FAQ, and guided troubleshooting.
- Synchronizing Entra identities/groups and Intune devices without writing back to those systems.
- Reconciling assets that appear simultaneously in Entra, Intune, ARGUS, HERMES, or other sources.
- Notifying affected users, CC/followers, and stakeholders according to policy.
- Supporting multiple Workspaces for IT, HR, Accounting, SAP, Facilities, or other functions.
- Maintaining security and confidentiality isolation between Workspaces.

## 2.3 What METIS Must Not Become

METIS must not become:

- A literal clone of Genuity or ManageEngine.
- An Entra ID or Intune administration platform.
- A duplicate of ARGUS or HERMES.
- A system that forces every department to adopt full ITIL processes.
- A UI overloaded with technical fields for end users.
- A collection of unnecessary microservices in the first release.

---

# 3. Architecture and Product Principles

1. **ITIL as the reference, configuration as the rule.** Statuses, priorities, urgencies, workflows, categories, and SLA definitions must not be hard-coded.
2. **Inbound/read-only by default.** Entra, Intune, and other authoritative sources are not administered from METIS.
3. **One identity, many relationships.** Entra users and groups are reused across tickets, approvals, assets, affected-user relationships, and notifications.
4. **One canonical asset, many sources.** The same device must not be duplicated merely because it appears in Intune, Entra, and ARGUS.
5. **Configuration over code.** Forms, statuses, rules, and automations should be managed from Settings whenever practical.
6. **Progressive disclosure.** End users see only the complexity they need.
7. **Workspace isolation.** Each Workspace controls its data, permissions, workflows, and knowledge.
8. **Explainable automation.** Every automatic assignment or correlation must be able to explain why it happened.
9. **Complete auditability.** Status, priority, assignment, SLA, rule, approval, and communication changes are recorded.
10. **API-first.** The UI must rely on versioned API contracts.
11. **No silent architecture drift.** Material changes require ADR review.
12. **Suite consistency.** METIS, ARGUS, and HERMES share a common visual system.

---

# 4. Workspace Model and Enterprise Service Management

## 4.1 Native IT/AskIT Workspace

The initial METIS installation must include an **IT / AskIT** Workspace that:

- Is created automatically.
- Cannot be deleted.
- May be renamed or rebranded without losing its internal identity.
- Includes the advanced ITSM, CMDB, and integration capabilities defined in this specification.

Expected IT Workspace capabilities:

- Ticketing and Service Requests.
- Incident Management.
- Major Incident Management.
- Problem Management.
- Change Management.
- Maintenance Window Management.
- SLA/OLA.
- CMDB / Asset relationships.
- ARGUS integration.
- HERMES integration.
- Entra / Intune inbound ingestion.
- Correlation / Impact / Blast Radius.
- Resolver Groups and Assignment Engine.
- Automation / Workflow.
- Knowledge / Self-Service.
- Advanced reporting.

## 4.2 Additional Workspaces

Any other department may create a new Workspace that operates as **simple ticketing** by default.

Examples:

- Human Resources.
- Accounting.
- SAP.
- Facilities.
- Procurement.
- Operations.

A simple Workspace must initially be able to operate with:

- Tickets/cases.
- Comments.
- Attachments.
- Status.
- Priority.
- Assignment.
- Notifications.
- Basic reporting.

It may later enable:

- Custom forms.
- Knowledge Base.
- Canned Responses.
- Surveys.
- Approvals.
- SLA.
- Automation.
- Service Catalog.
- Advanced workflows.
- Cross-workspace workflows.

![Workspace Model](assets/workspace_model.png){ width=90% }

## 4.3 Workspace Creation

Workspace creation should preserve the operational simplicity observed in Genuity while adding progressive capabilities.

Recommended wizard:

1. **Info:** name, description, icon, color/accent.
2. **People:** who can use it, Workspace Owners, agents/resolver groups.
3. **Starter Forms:** select an initial form or create a new one.
4. **Quick Settings / Capabilities:** defaults and optional capabilities.

The goal is for a department to become operational within a few minutes.

## 4.4 Workspace Lifecycle

Minimum states:

- Draft.
- Active.
- Archived.

A Workspace with historical records must not be physically deleted by default. Archive preserves cases, audit, and reporting.

## 4.5 Initial Roles

Global roles:

- **Platform Administrator**.

Minimum Workspace roles:

- **Workspace Administrator**.
- **Supervisor**.
- **Agent**.
- **End User**.

Roles must be configurable and extensible in future releases.

---

# 5. Common Functional Model: Work Item

METIS must avoid both a giant monolithic `ticket` table and completely disconnected functional modules. The recommended conceptual model is a base **WorkItem** with specializations.

WorkItem shares:

- Number.
- Title.
- Description.
- Status.
- Priority.
- Impact/Urgency where applicable.
- Workspace.
- Created By / Reported By.
- Requested For / Affected Users.
- Resolver Group.
- Assigned To.
- Location.
- Comments.
- Attachments.
- Timeline.
- Audit.
- Followers/CC.
- Stakeholders.
- SLA/OLA links.
- Related Items.

Initial specializations:

- Incident.
- Major Incident.
- Service Request.
- Problem.
- Change.
- Maintenance Window.
- Task.
- Generic Case/Ticket for simple Workspaces.

Specific fields:

- Incident: impact, urgency, affected service/CI, detection source.
- Problem: root cause, known error, workaround.
- Change: risk, plan, approvals, rollback, validation.
- Maintenance: expected impact envelope, vendor/reference, start/end.
- Task: parent WorkItem, checklist/assignee.

---

# 6. Status, Priority, Impact, and Urgency

## 6.1 Configurable Statuses

Each WorkItem type and each Workspace may have its own status catalog.

Recommended IT baseline:

- New / Open.
- Assigned.
- In Progress.
- Waiting on User.
- Waiting on Technician/Agent.
- Waiting on Vendor.
- Monitoring / Observation.
- Resolved.
- Closed.
- Cancelled.

Each status must map to a **stable semantic category** so reporting remains reliable even when visible labels change.

Minimum semantic categories:

- OPEN.
- ACTIVE.
- PENDING.
- RESOLVED.
- CLOSED.
- CANCELLED.

Changing a visible label must never destroy historical semantics.

## 6.2 Priority and Impact

Initial priorities:

- Critical.
- High.
- Medium.
- Low.

Suggested initial impact levels:

- Individual.
- Team/Department.
- Location/Site.
- Airport.
- Regional.
- Corporate.

Suggested initial urgency levels:

- Low.
- Normal.
- High.
- Critical.

Priority may be calculated through an Impact × Urgency matrix and may allow a manual override by authorized users, with an audited reason.

## 6.3 Visibility by Audience

Each configurable field must support, at minimum:

- Hidden.
- Visible.
- Read Only.
- Editable.
- Required.
- Conditionally Required.
- Conditionally Visible.

And these settings must be configurable by audience:

- End User.
- Agent.
- Supervisor.
- Workspace Administrator.
- Platform Administrator.

Security must not be purely visual: the API must enforce the same field-level authorization.

---

# 7. UX, Plain Language, and Contextual Help

METIS must assume that many business users are not familiar with ITIL, ITSM, or IT applications.

UX rule:

> **If a user needs to understand ITIL to complete a METIS form, the form is poorly designed.**

Example terminology mapping:

- `affected_user` → agent: **Affected User** → end user: **Who needs help?**
- `impacted_users` → agent: **Impacted Users** → end user: **Who else is affected?**
- `urgency` → agent: **Urgency** → end user: **How urgent is this?**
- `ci_id` → agent: **Affected CI** → end user: **Which device is involved?**
- `resolver_group` → agent: **Resolver Group** → end user: **normally hidden**.

Each field must be able to store:

- Internal Name.
- User-facing Label.
- Agent-facing Label.
- Placeholder.
- Help Text.
- Example.
- Validation Message.
- Visibility Rules.

Contextual help must work through:

- Hover.
- Click.
- Keyboard focus.
- Touch/tap.
- Screen readers.

Help content must be configurable without code changes.

---

# 8. On Behalf Of, Requested For, and Immediate Supervisor

METIS must clearly distinguish between the person who creates a case and the person for whom it is created.

Primary fields/relationships:

- **Created By / Reported By:** person who created the WorkItem.
- **Requested For:** person for whom the service is requested.
- **Affected User:** person experiencing the incident.
- **On Behalf Of:** indicates that the creator is acting for another user.
- **Immediate Supervisor:** the user's direct supervisor, sourced from Entra when available.

Example:

- Maria creates an incident.
- On Behalf Of: Marco.
- Affected User: Marco.
- Immediate Supervisor: Maria.

Inactive/disabled users retained in METIS must be selectable in controlled scenarios such as a disabled account, rehire, or offboarding case.

Configurable On Behalf Of permissions:

- Self only.
- Self + Direct Reports.
- Department.
- Location.
- Specific Group.
- Any User.

---

# 9. Identity & Asset Graph

## 9.1 Entra ID as the Authoritative Identity Source

Microsoft Entra ID will be the primary source for:

- Users.
- Groups.
- Group memberships.
- Account status.
- Immediate Supervisor/manager relationship.
- Department and other available attributes.

Synchronization behavior:

- Entra → METIS.
- Create local representation.
- Update local representation.
- Mark inactive when disabled/deleted externally.
- Never automatically hard-delete historical references.
- Never write changes back to Entra.

## 9.2 Intune

Intune will provide read-only information about managed devices, for example:

- Device ID.
- Device name.
- Serial number.
- OS/version.
- Compliance.
- Primary user.
- Management state.

METIS will not modify Intune.

## 9.3 Asset Reconciliation

The same device may appear in multiple sources. METIS must create a single canonical asset/CI and preserve source records.

![Identity & Asset Graph](assets/identity_asset_graph.png){ width=88% }

Conceptual example:

- Canonical Asset: PC-G23J8R2.
- Source record: Entra Device.
- Source record: Intune Managed Device.
- Source record: ARGUS, when applicable.
- Source record: HERMES, when applicable.

Reconciliation must prefer strong identifiers over hostname similarity.

Suggested confidence levels:

- Exact immutable ID / serial: auto-match.
- Strong composite match: auto-match or suggest according to policy.
- Hostname only: suggestion only; never an irreversible automatic merge.

## 9.4 Source Provenance and Attribute Authority

Each relevant external attribute must preserve its source.

Examples:

- Display Name → Entra.
- Email → Entra.
- Compliance → Intune.
- Device health → ARGUS.
- DDNS status → HERMES.
- Business criticality → METIS.
- Resolver group → METIS.

METIS may enrich objects with its own metadata without modifying the source system.

## 9.5 Relationships

An asset/CI may relate to:

- User(s).
- Group(s).
- Location.
- Airport.
- Department.
- Service.
- Business Service.
- Vendor.
- Resolver Group.
- Business Owner.
- Technical Owner.

These relationships drive impact, notifications, and assignment.

---

# 10. Self-Service and Digital Experience

The portal must not begin by asking, "What ticket do you want to open?" It should begin with, "What do you need to resolve?"

Self-service levels:

1. **Awareness:** known outages, maintenance, announcements.
2. **Knowledge:** articles, FAQ, contextual search.
3. **Guided Assistance:** decision trees, troubleshooting, read-only diagnostics.
4. **Assisted Escalation:** prefilled ticket with context and troubleshooting steps already attempted.

Functions:

- My Requests.
- My Devices.
- My Services.
- Known Outages.
- Scheduled Maintenance.
- Knowledge Search.
- Guided Troubleshooting.
- Service Catalog.
- Subscribe to outage updates.

If a known incident already affects the user, METIS should prevent unnecessary duplicate tickets and offer status/subscription before creating another case.

Self-service must never become a barrier. A clear **I still need help / Create Ticket** option must always be available.

Metrics:

- Self-Service Sessions.
- Successful resolutions.
- Ticket deflection.
- Searches without results.
- Knowledge gaps.
- Guided-flow success/failure.
- Conversion to ticket.

---

# 11. Form Engine and Service Catalog

## 11.1 Initial Baseline

The IT Workspace will begin with a single generic form:

**Generic IT Request / Report an IT Issue**.

Initial user-facing fields:

- Who needs help?
- What do you need help with?
- Description.
- Location.
- Affected Device.
- Who else is affected?
- Attachment.

Agent/internal fields:

- Priority.
- Urgency.
- Impact.
- Status.
- Resolver Group.
- Assigned Technician.
- Category/Subcategory.
- SLA Policy.
- Source.
- Related CI/Service.
- Correlation references.

## 11.2 Field Types

Minimum supported types:

- Short text.
- Long text / Rich text.
- Number.
- Date/time.
- Boolean.
- Radio.
- Checkbox.
- List / Multi-list.
- Tags.
- Email.
- Phone.
- User/Group selector.
- Asset/CI selector.
- Location selector.
- Vendor selector.
- Attachment.
- Followers/CC.
- Static/help text.

## 11.3 Form Logic

Must support:

- Conditional visibility.
- Conditional requiredness.
- Branching/multi-step forms.
- Defaults.
- Read-only values.
- Calculated values.
- End-user vs Agent view.
- Preview as End User / Agent.
- Configurable help text.

---

# 12. Initial IT Categories

The following starter catalog is provisional and fully configurable.

## Hardware

- Laptop.
- Desktop.
- Monitor.
- Peripheral.
- Printer.
- Replacement.
- Purchase.

## Software

- Installation.
- License.
- Error.
- Access.
- Upgrade.

## Network

- WiFi.
- Internet.
- VPN.
- LAN.
- Firewall.
- DNS.

## Access

- New Access.
- Modify Access.
- Remove Access.
- MFA.
- Password.
- Locked Account.

## Email

- Outlook.
- Shared Mailbox.
- Distribution List.
- Signature.
- Delivery Issue.

## Printing

- Printer Not Working.
- Scanner.
- Driver.
- Toner/Supplies.

## Mobile Devices

- iPhone.
- iPad.
- Enrollment.
- App Issue.

## Security

- Suspicious Email.
- Phishing.
- Endpoint Issue.
- Compliance.

## Account Management

- User Creation.
- User Update.
- Disable Account.
- Group Membership.

## Other

- General Question.
- Request for Assistance.

---

# 13. Incident Management and Observability

## 13.1 Monitoring Policy

The fact that ARGUS discovers a device does not imply that the device should create tickets.

Each device/CI, or a policy by device type, must support configuration for:

- Visible in inventory.
- Monitored.
- Generate alert.
- Generate METIS incident.
- Criticality.
- Failure confirmation delay.
- Recovery confirmation delay.
- Correlation enabled.
- Maintenance suppression enabled.

Example:

- iPad: visible/monitored, normally without automatic ticket creation.
- Router/Gateway: critical, creates an incident according to policy.

## 13.2 Correlation and Root-Symptom Suppression

ARGUS will send structured events. METIS will decide whether to:

- Ignore.
- Record only.
- Alert.
- Create an incident.
- Correlate with an existing incident.
- Elevate to a Major Incident.

![Correlation Pipeline](assets/event_pipeline.png){ width=92% }

Example:

A gateway-down event followed by unreachable APs, cameras, and POS devices should produce one root incident with correlated symptoms, not multiple independent incidents.

## 13.3 Hierarchical Correlation

Initial levels:

- Device.
- Site/Store.
- Airport.
- Regional.
- Corporate Service.

If multiple EWR routers fail within a correlated time window, METIS must evaluate whether the event represents an airport-wide outage.

## 13.4 Blast Radius

The Impact Engine must calculate or estimate:

- Affected locations.
- Affected devices/CIs.
- Affected critical CIs.
- Affected services.
- Business criticality.
- Percentage/extent of scope.

Blast Radius may influence Impact and Priority.

## 13.5 Major Incident

A Major Incident must aggregate:

- Parent/root incident.
- Child incidents or correlated events.
- Affected sites/services/CIs.
- Stakeholders.
- Communication cadence.
- Timeline.
- Recovery verification.

---

# 14. Problem Management

A Problem represents the underlying cause, or potential cause, of one or more incidents; it is not simply another name for an outage.

Functions:

- Relate incidents.
- Root Cause Analysis.
- Known Error.
- Workaround.
- Link to Change.
- Link to Knowledge.
- Post-incident review.
- Trend analysis.

A Massive Outage may later generate a Problem Record to investigate the root cause.

---

# 15. Change and Maintenance Management

## 15.1 Change

Change Management must support:

- Draft.
- Impact assessment.
- Risk.
- Implementation plan.
- Backout/Rollback plan.
- Approvals.
- Scheduled implementation.
- Validation.
- Post Implementation Review.
- Completed/Failed/Cancelled.

Suggested initial types:

- Standard.
- Normal.
- Emergency.

## 15.2 Maintenance Window

A Maintenance Window is a first-class object and may exist:

- Associated with a Change.
- Independently.
- Created by MCA.
- Reported by a third party/vendor.

Relevant fields:

- Provider/vendor.
- Vendor reference.
- Start/end.
- Affected location(s).
- Affected services.
- Expected impact.
- Related Change.
- Approval state.
- Communication schedule.

## 15.3 Expected Impact Envelope

Every maintenance window must be able to declare its expected impact:

- Locations.
- CIs.
- Services.
- Expected duration.
- Expected symptoms.

During the maintenance window:

- Expected events may be classified as suppressed/expected.
- Telemetry is never discarded.
- Events outside the expected envelope continue to be evaluated normally.
- If actual impact exceeds the envelope, METIS must alert and may create or escalate a Major Incident.

## 15.4 Conflicts and Blackout Windows

Before a maintenance window is approved, METIS should be able to detect conflicts with:

- Other Maintenance Windows.
- Changes.
- Known Major Events.
- Business blackout periods.
- Airport/operational events when recorded in METIS.

---

# 16. Approval Engine

Approvals must be configurable for Changes, Maintenance, Service Requests, and other eligible objects.

Supported approval methods:

- Simple majority.
- Qualified majority.
- Unanimous.
- Minimum number.
- Mandatory approver(s).
- Hybrid.

A configurable minimum approval percentage must be supported.

Example:

- ≥70% approval.
- AND IT Infrastructure mandatory approval.
- AND Operations mandatory approval.

No-response policy must be configurable:

- Count as No.
- Abstention.
- Exclude from denominator.
- Escalate.

Every decision must preserve:

- Approver.
- Decision.
- Timestamp.
- Comments.
- Context snapshot where appropriate.

---

# 17. Resolver Groups and Assignment Engine

## 17.1 Baseline

Initial resolver group:

**AskIT Helpdesk**.

Additional groups will be created later from Settings.

## 17.2 Concepts

- **Assignment Group / Resolver Group:** the team collectively responsible for the case.
- **Assigned To:** the individual currently working the case.

Group members reference identities synchronized from Entra.

## 17.3 Assignment Strategies

The Assignment Engine must be designed to support:

- Fixed assignee.
- Group queue.
- Broadcast/claim.
- Round Robin.
- Least Assigned.
- Least Recently Assigned.
- Weighted Round Robin.
- Weighted Load.
- Skill Based.
- Availability Based.

## 17.4 Workload Score

Workload must not be limited to a simple ticket count. Future policies may weight:

- Active ticket count.
- Priority.
- SLA pressure.
- Complexity.
- Estimated effort.
- Availability.

## 17.5 Skills and Availability

Future configurable capabilities:

- Skills matrix.
- Available.
- Busy.
- Out of Office.
- Vacation.
- On Call.
- Unavailable.

## 17.6 Explainability

Every automatic assignment must record:

- Rule matched.
- Candidate group.
- Assignment strategy.
- Candidate workload.
- Final assignee.

---

# 18. Service Level Management: SLA, OLA, and Agreements

## 18.1 Principles

Statuses must control service-level clocks. A case may have multiple clocks running at the same time.

Examples:

- First Response SLA.
- Resolution SLA.
- Assignment OLA.
- Acknowledgement OLA.
- Vendor SLA.
- Customer wait time.
- Approval timer.

![SLA/OLA Model](assets/sla_workflow.png){ width=90% }

## 18.2 Agreement Types

Configurable agreement types:

- SLA.
- OLA.
- Vendor SLA.
- Underpinning Contract target.
- Internal target.
- Custom agreement, including any OSA defined by MCA.

## 18.3 Initial IT SLA Baseline

Provisional baseline:

- **Critical:** First Response 15 min; Resolution Target 4 h; 24x7 calendar recommended.
- **High:** First Response 30 min; Resolution Target 8 business h; Business Hours.
- **Medium:** First Response 4 business h; Resolution Target 2 business days; Business Hours.
- **Low:** First Response 1 business day; Resolution Target 5 business days; Business Hours.

These values are a provisional baseline and must remain editable.

## 18.4 Calendar

Recommended initial Business Hours calendar:

- Monday-Friday.
- 08:00-17:00.
- America/New_York.
- Configurable holidays.

## 18.5 Pause/Resume

Initial examples:

- Waiting on User → may pause the Resolution SLA.
- Waiting on Vendor → may pause internal resolution and start a Vendor SLA.
- Resolved → stops the Resolution SLA.
- Closed → administrative closure.

Each versioned policy defines exact behavior.

## 18.6 Versioning

Changing a policy in the future must not silently recalculate historical cases. Every WorkItem retains a reference to the SLA/workflow/calendar version that was effective for that case.

---

# 19. Impacted Users, CC, Followers, and Stakeholders

METIS must distinguish among:

- **Affected/Impacted Users:** people who actually experience the impact.
- **CC / Followers:** people who want or need to follow public updates.
- **Stakeholders:** business or operational owners who must be kept informed.
- **Approvers:** people who make a formal decision.

Selectors may resolve:

- Entra Users.
- Entra Groups.
- METIS operational groups.
- Department.
- Location.
- External Contact where applicable.

Configurable notification levels:

- All public updates.
- Major updates only.
- Initial + Resolution only.
- Emergency only.
- Portal only / No email.

Recipient deduplication must ensure that a person who belongs to multiple selected groups receives only one equivalent notification.

---

# 20. Notification & Stakeholder Engine

Notifiable events include:

- Ticket created.
- Assignment change.
- Public comment.
- Status change.
- Priority change.
- SLA warning/breach.
- Major Incident declaration.
- Outage update.
- Recovery.
- Resolution/closure.
- Maintenance proposed.
- Maintenance approved/rejected.
- Maintenance reminder/start/completion.

Outage communications should be able to include:

- Scope.
- Affected locations/services.
- Status.
- Start time.
- Next update.
- Resolution.

Maintenance communications may be scheduled at 30d/14d/7d/48h/24h/1h/start/end according to policy.

Internal notes must never be sent to external/affected users unless an authorized user explicitly performs an action designed to do so.

---

# 21. Email Intake Gateway

## 21.1 Baseline

The Mailboxes section will initially be **empty**. The architecture must be ready to configure mailboxes later from Settings.

## 21.2 Future Behavior

Inbound email may:

- Create a new ticket.
- Update an existing ticket.
- Add attachments.
- Resolve the sender's identity.
- Correlate threads through Message-ID/In-Reply-To/References and a METIS token.

## 21.3 Spam, Quarantine, and Blocklist

From an email-created ticket or inbound message, authorized users must be able to:

- Mark as Spam.
- Block exact sender.
- Block a domain with elevated permissions.
- Quarantine.
- Release.
- Unblock.

The system must provide:

- Sender blocklist.
- Domain blocklist.
- Allowlist.
- Blocked keywords.
- Rate limiting.
- Loop detection.
- Audit.

Blocked email should not disappear silently; configurable quarantine is recommended.

---

# 22. Knowledge, Canned Responses, Surveys, Documents, and FAQ

## 22.1 Knowledge Base

The Knowledge Base must support multiple Workspaces and visibility scopes such as:

- Global.
- Workspace.
- Selected groups/users.
- Authenticated users.
- Agents only.
- Private/internal.

Suggested article types:

- How-To.
- Troubleshooting.
- Policy.
- Procedure.
- Known Error.
- FAQ.
- Reference.

## 22.2 Knowledge Gaps

METIS must measure searches with no result, failed self-service attempts, and ticket conversions in order to identify knowledge gaps.

## 22.3 Canned Responses

Supported scopes:

- Personal.
- Resolver Group.
- Workspace.
- Global.

Canned Responses should support variables/merge fields.

## 22.4 Surveys / CSAT

Surveys must be configurable by Workspace and triggering event, including examples such as:

- Ticket CSAT.
- Hardware delivery.
- Onboarding experience.
- HR request experience.
- Post-maintenance feedback.

## 22.5 Documents

Document repository metadata should include:

- Version.
- Owner.
- Workspace.
- Permissions.
- Tags.
- Review date.
- Optional expiration date.

## 22.6 FAQ

FAQ should be implemented as a specialized presentation/type of Knowledge Article where practical, avoiding unnecessary duplication.

---

# 23. Automation & Workflow Engine

## 23.1 Model

Automations follow the pattern:

**Trigger → Conditions → Actions**.

Triggers include:

- WorkItem created/updated.
- Comment added.
- Attachment added.
- Status/priority/assignment changed.
- Email received.
- Approval received.
- Time based.
- SLA threshold.
- ARGUS event.
- Connector health event.

Actions include:

- Set field.
- Assign group/user.
- Add follower/impacted user.
- Send email/notification.
- Create child task.
- Change status/priority.
- Start/pause timer.
- Request approval.
- Create/link Incident/Problem/Change.
- Schedule communication.
- Escalate.

## 23.2 Protected System Default Automations

METIS will include system automations that:

- Are predefined.
- Display a lock indicator.
- Cannot be deleted.
- Can be enabled/disabled.
- May expose limited parameters.
- Preserve execution order and audit history.

Suggested baseline:

1. Notify ticket created.
2. Notify public comment added.
3. Notify assignment changed.
4. Notify status changed.
5. Notify resolved/closed.
6. User public comment → Waiting on Agent/Technician (toggleable).
7. Agent public comment → Waiting on User (toggleable).

## 23.3 Workspace Automations

Workspace Administrators may create automations that are editable/deletable according to permissions.

## 23.4 Safety

Automation management must support:

- Draft.
- Test rule / dry-run.
- Enable/disable.
- Version history.
- Execution history.
- Success/failure/skipped reason.
- Configuration rollback where practical.

---

# 24. Reporting & Analytics

Initial ITSM metrics:

- Open/closed volume.
- Tickets by source/status/priority/category.
- First Response compliance.
- Resolution compliance.
- OLA compliance.
- Mean Time to Acknowledge.
- Mean Time to Resolve.
- Time waiting for user/vendor.
- Reopened cases.
- Escalations.
- Breaches / near breaches.
- Assignment workload.
- CSAT.

Segmentation dimensions:

- Workspace.
- Airport.
- Location.
- Department.
- Service.
- Resolver Group.
- Agent.
- Priority.
- Category.
- Vendor.
- Period.

Major Incident analytics:

- Blast radius.
- Duration.
- Affected sites/services.
- Detection-to-declaration time.
- Communication cadence.
- Recovery confirmation time.

Self-Service analytics:

- Deflection.
- Knowledge effectiveness.
- Knowledge gaps.

---

# 25. Integrations

![System Context](assets/system_context.png){ width=92% }

## 25.1 Microsoft Entra ID

- Inbound/read-only.
- Users, groups, memberships, manager relationship.
- Application Registration TBD.
- Least-privilege read permissions.

## 25.2 Microsoft Intune

- Inbound/read-only.
- Managed devices and management metadata.
- Application Registration TBD.

## 25.3 ARGUS

ARGUS responsibility:

- Observability/health events.
- UniFi site/device/VPN health.

METIS responsibility:

- Receives events.
- Applies monitoring policy.
- Correlates.
- Creates/updates ITSM records.

ARGUS must not become the Service Desk.

## 25.4 HERMES

HERMES provides events/status from its own domain. METIS uses that information for context and ITSM processes without assuming HERMES administration responsibilities.

## 25.5 Email

Connector configurable later. Mailbox list is empty in the initial baseline.

## 25.6 Connector Health

Every connector must expose:

- Mode/direction.
- Health.
- Last successful sync/event.
- Last error.
- Records processed.
- Retry state.

Prolonged connector degradation may create an internal incident according to policy.

---

# 26. Security and Authorization

## 26.1 Authentication

Primary corporate authentication:

- Microsoft Entra ID SSO.
- MFA governed by MCA's corporate Entra policy.

Additionally:

- Local bootstrap/break-glass administrator.
- No dependency on Entra for basic administrative recovery.
- Break-glass use must be strongly audited.

## 26.2 Authorization

Authorization layers:

- Platform RBAC.
- Workspace RBAC.
- Object-level authorization.
- Field-level authorization.
- Relationship/audience rules.

## 26.3 Workspace Confidentiality

Suggested Case Visibility levels:

- Standard.
- Restricted.
- Confidential.
- Highly Restricted.

A technical Platform Administrator must not automatically receive business authorization to read confidential HR case content merely because they administer the platform infrastructure. Permissions must separate technical administration from business-data authorization.

## 26.4 External Connectors

Invariants:

- Entra connector: no write permissions.
- Intune connector: no write permissions.
- Other authoritative sources: read-only unless a future explicit ADR approves otherwise.

## 26.5 Attachments

The attachment architecture must support:

- Allowed file types.
- Size limits.
- Malware scanning hooks.
- Content-type validation.
- Secure storage.
- Access control.

---

# 27. Audit and Unified Timeline

Every WorkItem must have a unified Timeline.

Events include:

- Human comments.
- Internal notes.
- Status changes.
- Assignment changes.
- Priority/impact changes.
- SLA actions.
- Automations.
- ARGUS/HERMES events.
- Approvals.
- Emails sent/received.
- Recovery confirmation.

Critical audit events must be functionally immutable.

Example timeline:

- 12:03 ARGUS detected gateway offline.
- 12:06 METIS created incident.
- 12:06 SLA started.
- 12:08 Agent acknowledged.
- 12:24 ARGUS detected recovery.
- 12:29 Recovery confirmed.
- 12:29 Incident auto-resolved per policy.

---

# 28. API Architecture

METIS will be API-first.

Suggested initial namespaces:

- `/api/v1/work-items`
- `/api/v1/incidents`
- `/api/v1/requests`
- `/api/v1/problems`
- `/api/v1/changes`
- `/api/v1/maintenance-windows`
- `/api/v1/tasks`
- `/api/v1/users`
- `/api/v1/groups`
- `/api/v1/assets`
- `/api/v1/cis`
- `/api/v1/services`
- `/api/v1/workspaces`
- `/api/v1/forms`
- `/api/v1/automations`
- `/api/v1/sla`
- `/api/v1/approvals`
- `/api/v1/events`
- `/api/v1/integrations`

Principles:

- Versioned contracts.
- Idempotency for ingest/sync where applicable.
- Consistent pagination/filter/sort semantics.
- Audit context.
- API authorization equivalent to UI authorization.
- Future webhooks/event contracts documented separately.

---

# 29. Recommended Technical Baseline (Not Frozen)

The final frontend stack remains TBD, but the following technical baseline is recommended for architecture work.

Backend:

- Python.
- FastAPI.
- SQLAlchemy.
- Alembic.
- Pydantic.

Data:

- PostgreSQL as the primary datastore.
- Redis for cache/jobs/coordination where applicable.

Architecture:

- Modular Monolith initially.
- Modules with clear boundaries.
- Background workers for synchronization, email, SLA, notifications, and event processing.

Frontend:

- Modern component-based web application.
- TypeScript recommended.
- Final framework TBD.
- Must consume the versioned API.

Deployment:

- Docker-friendly development and CI baseline.
- Production design and date: TBD.
- Kubernetes must not be assumed as an initial requirement.

These recommendations must be ratified through ADRs before the final engineering scaffold is considered frozen.

---

# 30. Non-Functional Requirements

## 30.1 Configurability

- Do not hard-code catalogs that are business configuration.
- Version critical policies.

## 30.2 Accessibility

Recommended target:

- WCAG 2.2 AA for primary flows.
- Keyboard navigation.
- Visible focus.
- Accessible tooltips.
- Screen-reader labels.
- Do not rely on color alone.

## 30.3 Performance

Initial targets to validate through testing:

- Common UI operations should feel perceptually fast.
- Lists use server-side filtering/pagination.
- Event processing is asynchronous.
- Slow external integrations must not block ticket creation.

## 30.4 Reliability

- Controlled retries.
- Idempotency in synchronization/event ingest.
- Dead-letter/error queues where necessary.
- Health endpoints.
- Connector health monitoring.

## 30.5 Observability

METIS must instrument itself with:

- Structured logs.
- Metrics.
- Traces where reasonable.
- Audit separated from operational logs.
- Optional internal system incidents.

---

# 31. Data Retention and Lifecycle

The exact retention policy is **TBD**.

Accepted principles:

- No hard-delete of external users/groups while historical references exist.
- No hard-delete of Workspaces with history by default.
- No recalculation of historical records using newly changed policies.

Recommended conservative baseline until formal approval:

- Do not implement destructive automatic purging of WorkItems, audit records, or attachments in the initial production release.
- Operational logs use configurable rotation.
- Knowledge uses review dates and does not require automatic expiration.
- Retention policies must be administrable and auditable.

Before production purges are enabled, an approved business/legal/compliance policy must exist where applicable.

---

# 32. Suite Branding and Design System

METIS, ARGUS, and HERMES must feel like products from the same suite.

Visual objective:

- Experience strongly inspired by the visual language and density of UniFi consoles.
- First-class Dark Mode.
- Equivalent Light Mode.
- Consistent typography, scale, spacing, buttons, cards, tables, navigation, and feedback across all three applications.

**Important:** implementation must use **original suite-owned design tokens and CSS**, not copied proprietary third-party CSS. The goal is perceptual consistency, not reuse of proprietary code.

## 32.1 Proposed Initial Tokens

### Dark

Initial Dark Mode tokens:

- `--suite-bg`: `#0B1220`
- `--suite-surface`: `#111C2E`
- `--suite-surface-elevated`: `#16243A`
- `--suite-border`: `#26354A`
- `--suite-text`: `#F4F7FB`
- `--suite-text-secondary`: `#AAB7C7`
- `--suite-text-muted`: `#76879B`
- `--suite-primary`: `#2D8CFF`
- `--suite-accent-cyan`: `#00B5F8`
- `--suite-success`: `#22C55E`
- `--suite-warning`: `#F59E0B`
- `--suite-danger`: `#EF4444`

### Light

Initial Light Mode tokens:

- `--suite-bg`: `#F4F7FA`
- `--suite-surface`: `#FFFFFF`
- `--suite-border`: `#DCE5EF`
- `--suite-text`: `#172033`
- `--suite-text-secondary`: `#5F6F82`
- `--suite-primary`: `#2D8CFF`

These are baseline design tokens and must be validated against real storyboards before visual design is frozen.

---

# 33. METIS Logo — 10 Concepts for Evaluation

The final METIS logo has not yet been selected. Ten conceptual directions are defined for a separate visual-selection round:

1. **Geometric Eye / Integrated M:** awareness, observation, and understanding.
2. **Shield + Central Node:** protection, control, and services.
3. **Abstract Owl:** strategic wisdom and intelligence.
4. **Monoline M:** technology identity, simplicity, and elegance.
5. **Hexagon with Core:** modularity, architecture, and connection.
6. **Radar / Pulse:** detection, monitoring, and response.
7. **Three Layers / Abstract Trident:** Service Management + observability + automation.
8. **Maze/Circuit Forming an M:** intelligently resolving complexity.
9. **Integrated Spark / Insight:** clarity, decision, and solution.
10. **Modern Abstract Column/Temple:** solidity and a subtle reference to Metis as strategic wisdom.

Visual generation of these concepts must be treated as a separate deliverable so a direction can be selected before branding is frozen.

---

# 34. Initial Configuration Baseline

## 34.1 Workspace

- Built-in Workspace: `IT / AskIT`.
- Custom Workspaces: none by default.

## 34.2 Form

- `Generic IT Request` only.

## 34.3 Resolver Group

- `AskIT Helpdesk` only.

## 34.4 Mailboxes

- Empty / Not Configured.

## 34.5 Application Registrations

- TBD.

## 34.6 Categories

- Starter catalog defined in Section 12.

## 34.7 SLA

- Baseline defined in Section 18.

## 34.8 Roles

- Platform Administrator.
- Workspace Administrator.
- Supervisor.
- Agent.
- End User.

## 34.9 System Automations

- Protected defaults defined in Section 23.

---

# 35. Initial UX/UI Storyboards

The following storyboards are low-fidelity artifacts used to validate information architecture, density, and flows; they are not final visual designs.

## 35.1 Self-Service Portal

![Self-Service Storyboard](assets/sb_portal.png){ width=96% }

Goals:

- Everyday language.
- Search-first experience.
- Known-outage interception.
- Service Catalog.
- My Requests / My Devices.

## 35.2 Agent Dashboard

![Agent Dashboard Storyboard](assets/sb_agent_dashboard.png){ width=96% }

Goals:

- Immediate operational status.
- SLA risk.
- Major Incidents.
- Connector health.

## 35.3 Ticket Detail

![Ticket Detail Storyboard](assets/sb_ticket_detail.png){ width=96% }

Goals:

- Conversation/timeline as the primary area.
- Context panel on the right.
- Public vs internal communications clearly separated.
- Related events, approvals, and assets.

## 35.4 Major Incident

![Major Incident Storyboard](assets/sb_major_incident.png){ width=96% }

Goals:

- Blast Radius.
- Correlated impact.
- Stakeholder communications.
- Recovery confirmation.

## 35.5 Create Workspace

![Workspace Creation Storyboard](assets/sb_workspace_create.png){ width=96% }

Goals:

- Create a Workspace in a few minutes.
- Template/capability progression.

## 35.6 Form Builder

![Form Builder Storyboard](assets/sb_form_builder.png){ width=96% }

Goals:

- Drag/configure.
- Audience-aware fields.
- Help text.
- End-user vs Agent view.

## 35.7 Automation Builder

![Automation Builder Storyboard](assets/sb_automation_builder.png){ width=96% }

Goals:

- Locked system automations are visible.
- Enable/disable.
- Clear trigger/condition/action model.

## 35.8 Integrations & Health

![Integrations Storyboard](assets/sb_integrations.png){ width=96% }

Goals:

- Direction/read-only mode is visible.
- Health and last sync are visible.
- Mailbox unconfigured state is represented.

---

# 36. Initial Formal Requirements

This list is not intended to be permanently exhaustive; it establishes the first traceable requirement catalog.

## General / Workspace

- **REQ-GEN-001:** METIS SHALL provide a built-in IT/AskIT Workspace.
- **REQ-GEN-002:** The built-in IT Workspace SHALL NOT be deletable.
- **REQ-WS-001:** Administrators SHALL be able to create additional Workspaces.
- **REQ-WS-002:** New non-IT Workspaces SHALL be able to start as simple ticketing systems.
- **REQ-WS-003:** Workspace capabilities SHALL be progressively enableable without data migration.
- **REQ-WS-004:** Workspace data and authorization SHALL be isolated by policy.
- **REQ-WS-005:** Workspace lifecycle SHALL include Draft, Active and Archived.

## Identity

- **REQ-ID-001:** Entra ID SHALL be the authoritative source for corporate users and groups.
- **REQ-ID-002:** Entra integration SHALL be inbound/read-only.
- **REQ-ID-003:** METIS SHALL NOT write user/group/device changes to Entra.
- **REQ-ID-004:** Deleted/disabled external identities SHALL be retained as inactive when referenced historically.
- **REQ-ID-005:** Group memberships SHALL be synchronized for selection and notifications.
- **REQ-ID-006:** Immediate Supervisor SHALL be derivable from Entra manager relationship when available.

## Intune / Assets

- **REQ-AST-001:** Intune integration SHALL be inbound/read-only.
- **REQ-AST-002:** METIS SHALL support canonical assets with multiple source records.
- **REQ-AST-003:** Source provenance SHALL be preserved.
- **REQ-AST-004:** Asset-to-user/group/location/service relationships SHALL be supported.
- **REQ-AST-005:** Reconciliation SHALL avoid unsafe automatic merge based only on hostname similarity.

## Work Items / UX

- **REQ-ITSM-001:** Statuses SHALL be configurable.
- **REQ-ITSM-002:** Statuses SHALL map to stable semantic categories.
- **REQ-ITSM-003:** Priorities, impact and urgency SHALL be configurable.
- **REQ-ITSM-004:** Field visibility/editability/requiredness SHALL be configurable by audience.
- **REQ-UX-001:** User-facing forms SHALL use plain language.
- **REQ-UX-002:** Ambiguous fields SHALL support contextual help on hover/focus/click/tap.
- **REQ-UX-003:** UI-hidden fields SHALL also be protected at API authorization level.
- **REQ-UX-004:** End User and Agent views SHALL be independently configurable.

## On Behalf / Notifications

- **REQ-OB-001:** A user SHALL be able to open a case On Behalf Of another authorized user.
- **REQ-OB-002:** Created By and Requested For/Affected User SHALL remain distinct.
- **REQ-OB-003:** Inactive users MAY be selectable for authorized case types.
- **REQ-NOT-001:** Impacted Users, Followers/CC and Stakeholders SHALL be distinct relations.
- **REQ-NOT-002:** Public updates MAY notify configured audiences; internal notes SHALL NOT be sent externally by default.
- **REQ-NOT-003:** Notification recipients SHALL be deduplicated.

## Monitoring / Incidents

- **REQ-MON-001:** Discovered devices SHALL NOT automatically imply incident creation.
- **REQ-MON-002:** Monitoring/ticketing policy SHALL be configurable by device/type/site/policy.
- **REQ-MON-003:** ARGUS events SHALL be eligible for correlation.
- **REQ-MON-004:** Dependent symptoms SHALL be correlatable to a root event.
- **REQ-MON-005:** Multiple site outages in one airport SHALL be eligible for Major Incident correlation.
- **REQ-MON-006:** METIS SHALL compute or estimate Blast Radius.
- **REQ-MON-007:** Maintenance suppression SHALL preserve telemetry and audit.
- **REQ-MON-008:** Unexpected impact outside a maintenance envelope SHALL remain incident-eligible.

## SLA/OLA

- **REQ-SLM-001:** SLA/OLA policies SHALL be configurable.
- **REQ-SLM-002:** A WorkItem MAY have multiple concurrent service-level clocks.
- **REQ-SLM-003:** Statuses SHALL be able to start/pause/resume/stop clocks by policy.
- **REQ-SLM-004:** Business calendars SHALL be configurable.
- **REQ-SLM-005:** Historical cases SHALL retain the effective policy/calendar version.
- **REQ-SLM-006:** Reporting SHALL calculate compliance from preserved clock history.

## Assignment

- **REQ-ASG-001:** Resolver Groups SHALL be configurable.
- **REQ-ASG-002:** Initial Resolver Group SHALL be AskIT Helpdesk.
- **REQ-ASG-003:** Assignment strategies SHALL include fixed, queue, round robin and load-based patterns.
- **REQ-ASG-004:** Automatic assignments SHALL be explainable/auditable.

## Change / Maintenance / Approval

- **REQ-CHG-001:** Maintenance Window SHALL be a first-class object.
- **REQ-CHG-002:** Maintenance MAY exist with or without a related Change.
- **REQ-CHG-003:** Maintenance SHALL support expected impact scope.
- **REQ-APP-001:** Approval policies SHALL support configurable percentage thresholds.
- **REQ-APP-002:** Approval policies SHALL support mandatory approvers and hybrid quorum.
- **REQ-APP-003:** No-response behavior SHALL be configurable.

## Email

- **REQ-MAIL-001:** METIS SHALL support email-to-ticket when a mailbox is configured.
- **REQ-MAIL-002:** Mailboxes SHALL be empty/unconfigured in the initial baseline.
- **REQ-MAIL-003:** Email threading SHALL correlate replies to existing cases.
- **REQ-MAIL-004:** Agents SHALL be able to mark inbound email-created cases as spam.
- **REQ-MAIL-005:** Exact senders SHALL be blockable; domain blocking SHALL require elevated permission.
- **REQ-MAIL-006:** Blocked mail SHOULD be quarantinable rather than silently discarded.

## Knowledge / Automation

- **REQ-KB-001:** METIS SHALL provide Knowledge Base, Canned Responses, Surveys, Documents and FAQ capabilities.
- **REQ-KB-002:** Knowledge visibility SHALL support Workspace/audience scopes.
- **REQ-AUT-001:** Automation SHALL implement Trigger/Conditions/Actions.
- **REQ-AUT-002:** System default automations SHALL be protected from deletion.
- **REQ-AUT-003:** Protected system automations SHALL be enableable/disableable.
- **REQ-AUT-004:** Workspace automations SHALL be configurable and auditable.
- **REQ-AUT-005:** Automation SHOULD support dry-run/test before enablement.

## Security / Platform

- **REQ-SEC-001:** Entra SSO SHALL be the primary corporate authentication method.
- **REQ-SEC-002:** A local break-glass administrator SHALL remain available.
- **REQ-SEC-003:** Break-glass usage SHALL be audited.
- **REQ-SEC-004:** External authoritative connectors SHALL use least-privilege read permissions where feasible.
- **REQ-SEC-005:** Confidential Workspace cases SHALL support restricted visibility.
- **REQ-API-001:** METIS SHALL expose versioned APIs for core domain operations.
- **REQ-AUD-001:** Material field/status/assignment/approval changes SHALL be auditable.

---

# 37. Initial Architecture Decision Register

## Accepted Product Decisions

Accepted ADR candidates:

1. **ADR-0001:** Entra/Intune authoritative connectors are inbound/read-only.
2. **ADR-0002:** Entra ID is authoritative for corporate identities/groups.
3. **ADR-0003:** External deleted identities are marked inactive, not silently removed from history.
4. **ADR-0004:** Built-in IT/AskIT Workspace is always present and non-removable.
5. **ADR-0005:** Additional Workspaces start simple and gain progressive capabilities.
6. **ADR-0006:** Canonical assets may aggregate multiple source records.
7. **ADR-0007:** User-facing complexity is hidden via audience-aware forms.
8. **ADR-0008:** System default automations can be locked from deletion but toggled on/off.
9. **ADR-0009:** ARGUS supplies events; METIS owns incident correlation and ITSM meaning.
10. **ADR-0010:** Suite UI uses shared original design tokens inspired by UniFi visual language.
11. **ADR-0011:** Repository-facing METIS documentation and Codex context are maintained in English.

## Technical Decisions Pending ADR Acceptance

- Modular Monolith initially.
- Python/FastAPI backend.
- PostgreSQL primary datastore.
- Redis for jobs/cache where applicable.
- TypeScript component-based frontend; framework TBD.
- Containerized development/deployment baseline.

---

# 38. TBD Register

The following items do not block documentation or the beginning of engineering foundation work.

- **Final logo:** 10 concepts defined; visual selection pending.
- **Microsoft App Registrations:** TBD.
- **Production mailboxes:** empty initially; TBD.
- **Exact retention policy:** TBD.
- **Production deployment architecture/date:** TBD.
- **Frontend framework:** TBD.
- **Complete category catalog:** configurable; starter catalog defined.
- **Complete form catalog:** one generic IT form initially.
- **Complete resolver group catalog:** AskIT Helpdesk only initially.
- **Full automation catalog:** system basics only initially.
- **Final per-Workspace role matrix:** configurable; basic roles defined.

---

# 39. Documentation and Engineering Roadmap

## Phase 0A — Discovery & Conceptualization

**Status: Complete.**

## Phase 0B — Architecture & Documentation Baseline

Deliverables:

- This specification.
- Requirements catalog.
- ADRs.
- ERDs/domain diagrams.
- UI storyboards.
- Security architecture.
- Integration contracts.

## Phase 0C — Codex Architecture Review

Codex must:

- Search for contradictions.
- Identify omitted requirements.
- Review security and permissions.
- Review module boundaries.
- Evaluate data modeling.
- Propose improvements without automatically modifying invariants.

## Phase 1 — Engineering Foundation

- Repository structure.
- Core backend scaffold.
- Database/migrations.
- Authentication foundation.
- Workspace foundation.
- User/role model.
- API framework.
- Frontend shell/design tokens.
- CI/tests.

## Phase 2 — Core Ticketing

- Generic IT form.
- WorkItem lifecycle.
- AskIT Helpdesk resolver group.
- Comments/attachments/timeline.
- Status/priority/category configuration.
- Initial SLA engine.

## Phase 3 — Identity & Integrations

- Entra ingestion.
- Intune ingestion.
- Asset reconciliation.
- ARGUS event contracts.
- HERMES event contracts.

## Phase 4 — Advanced ITSM & Intelligence

- Problem/Change/Maintenance.
- Approval engine.
- Major Incident.
- Correlation/Blast Radius.
- Notifications.
- Email Intake.

---

# 40. Implementation and Codex Review Invariants

1. METIS SHALL NOT write user/group/device administration changes to Entra ID.
2. METIS SHALL NOT write device-management changes to Intune.
3. External source attributes remain owned by their authoritative systems.
4. Historical identities referenced by cases are not silently hard-deleted.
5. The built-in IT/AskIT Workspace cannot be deleted.
6. UI-hidden sensitive fields must also be protected by API authorization.
7. Internal notes are not externally distributed by default.
8. Suppressed maintenance events remain observable/auditable.
9. Historical SLA results use the policy/calendar version effective at the time.
10. Source provenance must be preserved for synchronized/reconciled records.
11. Architectural changes to these invariants require explicit ADR review.
12. New microservices must not be introduced without demonstrated need and ADR justification.

---

# Appendix A — Initial Glossary

**Affected User / Impacted User:** person affected by the situation.  
**Assigned To:** technician/person currently working the case.  
**Blast Radius:** estimated scope of an incident's impact.  
**CI (Configuration Item):** configuration element relevant to a service.  
**Created By / Reported By:** person who created the case.  
**Follower / CC:** person/group receiving public updates according to policy.  
**Immediate Supervisor:** the user's direct supervisor; preferred UI label instead of "Manager."  
**Major Incident:** high-severity, broad-scope incident requiring special coordination.  
**Maintenance Window:** planned maintenance period with expected impact.  
**OLA:** internal operational commitment between teams.  
**On Behalf Of:** relationship in which one person creates a case for another.  
**Problem:** underlying or potential cause of one or more incidents.  
**Requested For:** person for whom a service is requested.  
**Resolver Group:** group responsible for resolving/managing the case.  
**SLA:** service commitment measured by one or more clocks.  
**Stakeholder:** person/group that must be informed because of business or operational responsibility.  
**Workspace:** logical Service Desk/business-service area within METIS.  
**WorkItem:** base entity for cases, requests, incidents, problems, changes, maintenance, and tasks.

---

# Appendix B — Functional Product References

The following platforms are used as pattern references, not specifications to copy:

- **Genuity:** ticket UI simplicity, Workspaces, Form Builder, Knowledge Base, and automation builder.
- **ManageEngine ServiceDesk Plus:** ITIL/ESM depth, processes, and Service Management models.
- **UniFi Console:** visual-experience and density reference for the METIS/ARGUS/HERMES suite.

Implementation must remain original and owned by the MCA suite; it must not depend on copying proprietary third-party CSS, assets, or code.

---

# Appendix C — Baseline Review Criteria

Before Architecture Baseline v1.0 is declared frozen, review the following:

- Does every requirement have a responsible module?
- Do integrations respect inbound/read-only direction?
- Is Workspace separation sufficient for HR/confidential data?
- Does the WorkItem model avoid duplication without becoming an unmanageable table?
- Can SLA/OLA history be reconstructed reliably?
- Does Monitoring Policy prevent noise from non-critical devices?
- Does Correlation prevent ticket storms?
- Can Maintenance suppress expected impact without hiding unexpected impact?
- Is Assignment explainable and auditable?
- Can end-user forms hide ITIL complexity without losing internal rigor?
- Does email security prevent loops, spam, and ticket storms?
- Can protected system automations be updated safely during upgrades?
- Can the Design System be shared by METIS, ARGUS, and HERMES?
- Are TBD items isolated so they do not block Phase 1?

---

**End of METIS Architecture & Functional Specification v1.0 — Initial Baseline**
