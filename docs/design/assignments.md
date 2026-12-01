# Coded assignments and participant desk

| Boundary | Contract |
| --- | --- |
| Input | Frozen protocol, coded reference objects and role context |
| Output | Unique assignments and scoped read models |
| Requirement IDs | BA02, BA03, BA08 |
| Acceptance | [BA-A03](../acceptance-plan.md#ba-a03), [BA-A06](../acceptance-plan.md#ba-a06) |

```mermaid
flowchart TD
    IN["Frozen protocol, coded reference objects and role context"] --> Check{"Valid input and current revision?"}
    Check -->|No| Bad["Return explicit diagnostic"]
    Check -->|Yes| N0
    N0["Create a distinct assignment per protocol, sample, laboratory and measurand"] --> N1
    N1["Bind participant commands to the authenticated local session and assigned obligation"] --> N2
    N2["Return own submission form and method notes before release"] --> N3
    N3["Apply one shared policy to API reads, downloads, reports and job results"] --> OUT
    OUT["Unique assignments and scoped read models"]
```

## Processing

1. Create a distinct assignment per protocol, sample, laboratory and measurand. Put laboratory identity and code mapping in a coordinator-only relation.

2. Bind participant commands to the authenticated local session and assigned obligation. Derive the principal server-side. Use assignment IDs in write checks, and codes in shared report projections.

3. Return own submission form and method notes before release. After release, load only the immutable coded projection for the permitted study.

4. Apply one shared policy to API reads, downloads, reports and job results. Do not fetch restricted rows into the participant browser.

## Failures and evidence

Expected domain results include ASSIGNMENT_EXISTS, WRONG_PARTICIPANT, STUDY_NOT_RELEASED. Report affected records and input path where relevant. Version checks happen at commit. A rejected operation keeps the selected revision and published report. A completed operation records its command receipt and append-only audit event with the affected IDs.

Record input version, effective rules and result identity so the checker can reconstruct the outcome independently.
