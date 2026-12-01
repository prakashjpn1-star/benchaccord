# Reports and reproducible publication

| Boundary | Contract |
| --- | --- |
| Input | Reviewed snapshot and deterministic exact calculation |
| Output | Reviewer and participant report projections plus manifest |
| Requirement IDs | BA08, BA09, BA10 |
| Acceptance | [BA-A03](../acceptance-plan.md#ba-a03), [BA-A06](../acceptance-plan.md#ba-a06), [BA-A07](../acceptance-plan.md#ba-a07), [BA-A08](../acceptance-plan.md#ba-a08) |

```mermaid
flowchart TD
    IN["Reviewed snapshot and deterministic exact calculation"] --> Check{"Valid input and current revision?"}
    Check -->|No| Bad["Return explicit diagnostic"]
    Check -->|Yes| N0
    N0["Freeze selected protocol, coded assignment, submission versions, inclusion decisions, exact calculations and rounding configuratio"] --> N1
    N1["Build full reviewer output and a separate participant projection from the same snapshot"] --> N2
    N2["Stage report bytes and a digest manifest"] --> N3
    N3["Independently restore and recompute every selected value; open an already-published report by immutable ID"] --> OUT
    OUT["Reviewer and participant report projections plus manifest"]
```

## Processing

1. Freeze selected protocol, coded assignment, submission versions, inclusion decisions, exact calculations and rounding configuration. Verify every digest.

2. Build full reviewer output and a separate participant projection from the same snapshot. Exclude aliases, private notes and unrelated participant details from the latter.

3. Stage report bytes and a digest manifest. Verify both projections and use a current-revision check before selecting the complete package atomically.

4. Independently restore and recompute every selected value; open an already-published report by immutable ID. Lost responses return the original publication receipt.

## Failures and evidence

Expected domain results include STALE_SNAPSHOT, DIGEST_MISMATCH, PUBLICATION_BLOCKED. Report affected records and input path where relevant. Version checks happen at commit. A rejected operation keeps the selected revision and published report. A completed operation records its command receipt and append-only audit event with the affected IDs.

Record input version, effective rules and result identity so the checker can reconstruct the outcome independently.
