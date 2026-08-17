# METIS Architectural Invariants

These rules are part of the initial architecture baseline. They may be changed only through explicit architecture review and an ADR.

1. METIS SHALL NOT use synchronization connectors to write administrative changes to Microsoft Entra ID.
2. METIS SHALL NOT use synchronization connectors to write device-management changes to Microsoft Intune.
3. External authoritative source attributes remain owned by their source systems.
4. External source integrations are inbound/read-only for authoritative administration unless a future, explicitly approved action integration is separately designed and documented.
5. Historical identities and source records referenced by WorkItems are not silently hard-deleted.
6. The built-in `IT / AskIT` Workspace cannot be deleted.
7. Custom Workspaces may begin as simple ticketing systems and progressively enable capabilities without data migration to another product.
8. Sensitive fields hidden by the UI must also be protected by server-side authorization.
9. Internal notes are not externally distributed by default.
10. Maintenance-window suppression never deletes telemetry, events, or audit history.
11. Historical SLA/OLA calculations use the policy and calendar version effective for that WorkItem.
12. Source provenance is preserved for synchronized and reconciled records.
13. Major architectural changes require ADR review.
14. The initial deployment architecture is a modular monolith; microservices require demonstrated need and ADR justification.
15. Repository-facing METIS content and Codex project context are maintained in English.
