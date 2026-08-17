# METIS

METIS is Master ConcessionAir's Enterprise Service Management platform.

The platform is designed around a built-in advanced `IT / AskIT` Workspace with ITSM/ITIL, operational intelligence, ARGUS/HERMES integration, identity/device context, SLA/OLA, automation, knowledge, self-service, and Major Incident capabilities. Additional organizational Workspaces can start as simple ticketing systems and progressively enable capabilities as required.

## Current status

**Architecture & Functional Specification v1.0 — Initial Baseline / Codex Review**

No production deployment is defined yet. Explicit TBD items in the specification are intentionally unresolved and must not be silently treated as approved decisions.

## Primary specification

- `docs/specification/METIS_Architecture_Functional_Specification_v1.0.md`

## Key repository guidance

- `AGENTS.md` — Codex/project instructions.
- `docs/INVARIANTS.md` — architecture rules that require ADR review to change.
- `docs/adr/` — Architecture Decision Records.
- `docs/requirements/` — formal requirement extraction area.
- `docs/review/` — review prompts and review support material.
- `docs/specification/assets/` — architecture diagrams and low-fidelity storyboards.

## Codex architecture review

From the repository root:

```bash
./scripts/codex-architecture-review.sh
```

The review launches Codex with a read-only sandbox and the repository architecture-review prompt.

## Language policy

All repository-facing METIS documentation, requirements, ADRs, diagrams, storyboard labels, implementation guidance, source-code comments, and Codex instructions must be maintained in **English**.

## Security note

Do not commit production credentials, Microsoft application secrets, API keys, passwords, tokens, or private certificates.
# metis
