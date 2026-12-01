# Replicates and correction history

| Boundary | Contract |
| --- | --- |
| Input | Assignment ID, expected revision, method and replicate array |
| Output | Immutable submission revision linked to its predecessor |
| Requirement IDs | BA03, BA04, BA07, BA09 |
| Acceptance | [BA-A03](../acceptance-plan.md#ba-a03), [BA-A01](../acceptance-plan.md#ba-a01), [BA-A02](../acceptance-plan.md#ba-a02), [BA-A05](../acceptance-plan.md#ba-a05), [BA-A07](../acceptance-plan.md#ba-a07) |

```mermaid
flowchart TD
    IN["Assignment ID, expected revision, method and replicate array"] --> Check{"Valid input and current revision?"}
    Check -->|No| Bad["Return explicit diagnostic"]
    Check -->|Yes| N0
    N0["Require stable replicate IDs and the allowed count"] --> N1
    N1["Store accepted numeric data separately from method notes and explicit status"] --> N2
    N2["A correction names its superseded submission revision"] --> N3
    N3["If a selected version was frozen, retain it and open a successor-analysis impact item"] --> OUT
    OUT["Immutable submission revision linked to its predecessor"]
```

## Processing

1. Require stable replicate IDs and the allowed count. Validate every entry and append one full immutable revision inside the command transaction.

2. Store accepted numeric data separately from method notes and explicit status. Distinguish a valid nonnumeric status from an invalid input rejected before commit.

3. A correction names its superseded submission revision. Compare that against the current tip to prevent competing corrections from forking silently.

4. If a selected version was frozen, retain it and open a successor-analysis impact item. Replay an identical command from its original receipt.

## Failures and evidence

Expected domain results include VERSION_CONFLICT, INVALID_REPLICATE, CORRECTION_PENDING. Report affected records and input path where relevant. Version checks happen at commit. A rejected operation keeps the selected revision and published report. A completed operation records its command receipt and append-only audit event with the affected IDs.

Record input version, effective rules and result identity so the checker can reconstruct the outcome independently.
