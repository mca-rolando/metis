# Architecture Decision Records

METIS uses Architecture Decision Records (ADRs) for material technical and product architecture decisions.

## Statuses

- Proposed
- Accepted
- Superseded
- Rejected

## Rules

- Do not use an ADR to silently override the Architecture & Functional Specification.
- Changes to architectural invariants require explicit review.
- A superseding ADR must reference the ADR it replaces.
- ADRs must be written in English.

## Initial ADR candidates

The specification already identifies initial decisions that should be extracted into individual ADRs before the engineering architecture is frozen, including:

- Modular monolith as the initial architecture.
- PostgreSQL as the recommended primary datastore.
- Entra ID as the authoritative corporate identity source.
- External source synchronization connectors are inbound/read-only.
- Canonical METIS assets may reconcile multiple source records.
- The IT/AskIT Workspace is built-in and non-removable.
- Custom Workspaces use progressive capabilities.
- Stable semantic state categories sit beneath configurable status labels.
- ARGUS provides events; METIS owns incident correlation and business impact interpretation.
- Repository-facing project content is English-only.
