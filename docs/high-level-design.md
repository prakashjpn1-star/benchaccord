# High-level design

Compare measurements of fictional metal reference blocks across participating desks. Each laboratory contributes one value, and every converted replicate, exclusion and correction can be traced to its original submission.

```mermaid
flowchart TB
    Browser["Browser windows"] --> Application["Application operations"]
    Headless["Headless check interface"] --> Application
    Application --> Domain["BenchAccord domain"]
    Domain --> DB[("SQLite revisions and receipts")]
    Domain --> Job["Bounded calculation and export"]
    Job --> Files["Immutable packages and digests"]
    Oracle["Independent checker"] --> Files
```

Use one authoritative writer queue and short SQLite write transactions. Long work reads pinned revisions outside the writer. Selection rechecks its base under the write lock. The browser displays workflow state and blockers using the same service as the headless harness.

```mermaid
flowchart LR
    C0["Protocol and units"] --> C1
    C1["Coded assignments and participant desk"] --> C2
    C2["Replicates and correction history"] --> C3
    C3["Exact analysis snapshot and statistics"] --> C4
    C4["Analysis review and revision impact"] --> C5
    C5["Reports and reproducible publication"]
```

| Component | Consumes | Produces |
| --- | --- | --- |
| [Protocol and units](design/protocol.md) | Protocol specification and exact units | Frozen protocol revision or field diagnostics |
| [Coded assignments and participant desk](design/assignments.md) | Frozen protocol, coded reference objects and role context | Unique assignments and scoped read models |
| [Replicates and correction history](design/submissions.md) | Assignment ID, expected revision, method and replicate array | Immutable submission revision linked to its predecessor |
| [Exact analysis snapshot and statistics](design/statistics.md) | Pinned protocol, selected submissions and reviewed inclusion set | One lab mean per assignment and exact summary |
| [Analysis review and revision impact](design/review.md) | Frozen analysis, reviewer decision and current revision | Reviewed selection or recorded successor impact |
| [Reports and reproducible publication](design/publication.md) | Reviewed snapshot and deterministic exact calculation | Reviewer and participant report projections plus manifest |

```mermaid
sequenceDiagram
    participant U as One local desk
    participant A as Application operation
    participant D as SQLite writer
    U->>A: Command ID and expected revision
    A->>D: Begin write and inspect stored receipt
    alt Matching command already accepted
        D-->>U: Return original outcome
    else New valid command
        A->>D: Recheck role revisions and domain predicates
        A->>D: Write domain state event and receipt
        A->>D: Commit
        D-->>U: Accepted revision and recorded sequence
    end
```

Protocol DRAFT → FROZEN → OPEN_FOR_SUBMISSION → CLOSED. An analysis moves DRAFT → FROZEN → REVIEWED → PUBLISHED. A publication is immutable. A changed selection, correction or reviewed exclusion creates a successor analysis with its own identifier.

Pins give each pure domain calculation an immutable input. Reviewer decisions apply to exactly those inputs, so a later edit requires a new review or an explicit impact item.
