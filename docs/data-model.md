# Logical data model

```mermaid
erDiagram
    PROTOCOL_REVISION ||--o{ MEASURAND : defines
    MEASURAND ||--o{ UNIT_DEFINITION : permits
    PROTOCOL_REVISION ||--o{ ASSIGNMENT : freezes
    ASSIGNMENT ||--o{ SUBMISSION_REVISION : receives
    SUBMISSION_REVISION ||--o{ REPLICATE : contains
    ANALYSIS ||--o{ SELECTION : pins
    SUBMISSION_REVISION ||--o{ SELECTION : supports
    SELECTION ||--o{ EXCLUSION_DECISION : reviews
    ANALYSIS ||--o{ REPORT : publishes
```

| Record | Key or constraint | Invariant |
| --- | --- | --- |
| assignment | UNIQUE(protocol_revision, sample_id, lab_alias_id, measurand_id) | Identity is private; exposed assignment and study code are stable. |
| submission_revision | UNIQUE(assignment_id, version), UNIQUE(supersedes_id) | Linear correction history. |
| replicate | PRIMARY KEY(submission_id, replicate_id) | Accepted values have original magnitude/unit, nonnumeric states omit magnitude. |
| selection | PRIMARY KEY(analysis_id, assignment_id) | Pinned submission and reviewed inclusion. Group validation enforces one lab value per measurand. |
| analysis | PRIMARY KEY(analysis_id) | Immutable after freeze, successor links track revised inputs. |
| report | UNIQUE(analysis_id, projection) | Separate access-controlled reviewer and participant files. |

Shared tables hold a versioned workspace, selected manifest, actor roles, commands, immutable events and staging jobs. command_id is unique; store canonical command digest, actor, action, target, expected revision, result and commit sequence. Each audit event refers to its command receipt. Save the receipt and write effects in one transaction.

Commands and stored reports use stable ASCII IDs and canonical decimal strings for wide integer values. UTC instants are milliseconds. CSV/JSON import adapters validate types before calling the same commands. The domain additionally validates cross-record constraints that the JSON Schema cannot decide.

SQLite runs with foreign keys enabled per connection, WAL, a bounded busy timeout and synchronous FULL in the reference setup. Migration selects a recognised schema version; an unknown version blocks writes. Keep immutable revisions insert-only through the command service. Digest-addressed files are staged and verified before a transaction selects their manifest.
