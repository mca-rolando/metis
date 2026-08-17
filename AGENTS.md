# METIS Codex Instructions

## Language policy

- All repository-facing content MUST be written in English.
- This includes source code comments, documentation, requirements, ADRs, diagrams, storyboard labels, test descriptions, commit-ready generated content, and Codex review artifacts.

## Source-of-truth order

When reviewing or implementing METIS, use this precedence:

1. `docs/specification/METIS_Architecture_Functional_Specification_v1.0.md`
2. `docs/INVARIANTS.md`
3. Accepted ADRs in `docs/adr/`
4. Formal requirements in `docs/requirements/`
5. Other repository documentation

If two sources conflict, STOP and report the conflict instead of silently choosing one.

## Architectural review behavior

- Do not silently change accepted architecture decisions.
- Treat explicit TBD items as unresolved; do not invent final values.
- Separate findings from proposals.
- Any proposal that changes an invariant, security boundary, authoritative data source, or major subsystem responsibility requires an ADR.
- During a read-only architecture review, do not modify files unless the user explicitly changes the task to implementation/editing.

## Non-negotiable baseline constraints

- Microsoft Entra ID is authoritative for corporate identities and groups.
- Microsoft Intune is authoritative for managed-device information in its domain.
- External authoritative connectors are inbound/read-only for administration. METIS must not mutate users, groups, memberships, devices, or source-platform configuration through synchronization connectors.
- Source provenance must be preserved.
- Historical identities referenced by cases must not be silently hard-deleted.
- The built-in `IT / AskIT` Workspace cannot be deleted.
- Other Workspaces start simple and gain capabilities progressively through configuration.
- UI-hidden sensitive fields must also be protected by API-level authorization.
- Internal notes must not be distributed to end users or external recipients by default.
- Maintenance suppression must never erase telemetry or audit history.
- Historical SLA/OLA results must use the policy/calendar version effective for the relevant WorkItem.
- Initial architecture is a modular monolith. Do not introduce microservices without demonstrated need and an ADR.
- METIS is API-first.

## External systems

- ARGUS observes infrastructure and provides events/operational context.
- HERMES provides information in its DDNS/connectivity domain.
- METIS interprets business impact, correlates events, owns ITSM/ESM workflows, assignments, approvals, communications, SLA/OLA measurement, and audit.

## Product behavior

- ITIL is the reference model, but statuses, priorities, urgency, impact, categories, workflows, SLA/OLA, and most process values are configurable.
- The default IT resolver group is `AskIT Helpdesk`.
- The initial IT form is `Generic IT Request`.
- Initial mailbox configuration is intentionally empty.
- Protected system automations cannot be deleted, but can be enabled or disabled.
- End-user UX must use plain language and progressive disclosure; users should not need ITIL knowledge to request help.
- Contextual help must work through hover, focus, click, and touch, with keyboard/accessibility support.

## Engineering expectations

- Prefer simple, maintainable designs over premature abstraction.
- Every state-changing feature must be auditable.
- Every new external connector must document data authority, direction, failure behavior, and security permissions.
- Security boundaries must be enforced server-side, not only in the UI.
- New behavior should include tests appropriate to its risk: unit, integration, API, migration, workflow, or engine tests.
- Never commit secrets, tokens, passwords, API keys, tenant secrets, or production credentials.
- Update architecture/requirements/ADRs when implementation materially changes documented behavior.
