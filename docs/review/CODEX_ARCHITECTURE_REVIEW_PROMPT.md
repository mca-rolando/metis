Perform a comprehensive READ-ONLY architecture and product specification review of the METIS repository.

First read `AGENTS.md`, `docs/INVARIANTS.md`, and the complete `docs/specification/METIS_Architecture_Functional_Specification_v1.0.md`. Inspect all architecture diagrams and UI storyboards under `docs/specification/assets/` where useful.

Do not edit files during this review. Do not silently resolve TBD items. Do not replace accepted decisions with your preferred architecture. You may challenge decisions, but clearly label alternatives as proposals and identify any ADR that would be required.

Review METIS as an Enterprise Service Management platform with a built-in advanced IT/AskIT Workspace and optional simple-to-progressive custom Workspaces.

Evaluate at least the following:

1. Internal consistency and contradictions in the specification.
2. Missing functional requirements or ambiguous behavior.
3. WorkItem/domain model risks, especially shared vs specialized ITSM objects.
4. Workspace isolation, capabilities, RBAC, confidentiality, and cross-workspace workflows.
5. Entra ID and Intune inbound/read-only identity/device ingestion design.
6. Asset/CI reconciliation and source-provenance design.
7. ARGUS/HERMES event integration boundaries.
8. Correlation, dependency graph, blast radius, Major Incident, and outage deduplication logic.
9. Maintenance windows, expected-impact envelope, change governance, approvals, and quorum.
10. SLA/OLA clocks, pause/resume semantics, calendars, policy versioning, and reportability.
11. Resolver groups, assignment strategies, workload scoring, availability, and escalation.
12. Email-to-ticket, threading, spam/blocking/quarantine, mail loops, and notification recipients.
13. Protected system automations, workflow safety, ordering, versioning, test/preview, and auditability.
14. Self-service, Knowledge Base, guided troubleshooting, and known-outage deflection.
15. User-facing simplicity, contextual help, accessibility, responsive design, and progressive disclosure.
16. Security architecture, least privilege, secrets, audit, attachment handling, and API authorization.
17. API-first/modular-monolith suitability and boundaries that should be preserved for future extraction.
18. Data consistency, concurrency, idempotency, retries, event ordering, and failure recovery.
19. Observability and operational health for METIS itself.
20. Testing strategy and requirements traceability.
21. Scalability risks for approximately 100+ sites and future organizational growth.
22. English-only repository/documentation consistency.
23. Whether current TBD items truly do not block Phase 1.
24. Any missing ADRs that should exist before implementation.

Output structure:

- Executive Summary
- Readiness Verdict: GO / GO WITH CONDITIONS / NO-GO
- P0 Critical Findings
- P1 High-Priority Findings
- P2 Medium-Priority Findings
- P3 Improvements / Nice-to-Have
- Contradictions / Ambiguities
- Security Findings
- Data / Domain Model Findings
- ITSM / ESM Process Findings
- Integration Findings
- UX / Accessibility Findings
- Automation / SLA / Assignment Findings
- Testing / Operability Findings
- Recommended ADRs Before Phase 1
- Recommended Documentation Changes
- Items That Should Remain TBD
- Proposed Phase 1 Entry Criteria

For every finding, cite the relevant section or requirement when possible. Avoid generic advice. Make findings actionable and specific to METIS.
