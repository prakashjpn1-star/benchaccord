# Analysis review and revision impact

| Boundary | Contract |
| --- | --- |
| Input | Frozen analysis, reviewer decision and current revision |
| Output | Reviewed selection or recorded successor impact |
| Requirement IDs | BA06, BA07, BA08, BA09 |
| Acceptance | [BA-A04](../acceptance-plan.md#ba-a04), [BA-A05](../acceptance-plan.md#ba-a05), [BA-A03](../acceptance-plan.md#ba-a03), [BA-A06](../acceptance-plan.md#ba-a06), [BA-A07](../acceptance-plan.md#ba-a07) |

```mermaid
flowchart TD
    IN["Frozen analysis, reviewer decision and current revision"] --> Check{"Valid input and current revision?"}
    Check -->|No| Bad["Return explicit diagnostic"]
    Check -->|Yes| N0
    N0["Present selected/alternate submission references and their converted values"] --> N1
    N1["Bind reviewer decision to the frozen analysis revision, member identity and exact selected submission ID"] --> N2
    N2["Recheck draft revision and selected membership under the writer before appending the decision and receipt"] --> N3
    N3["A late submission or correction is a proposed change to a successor analysis"] --> OUT
    OUT["Reviewed selection or recorded successor impact"]
```

## Processing

1. Present selected/alternate submission references and their converted values. Preview any exclusion by recomputing membership and its exact summary outside the write transaction.

2. Bind reviewer decision to the frozen analysis revision, member identity and exact selected submission ID. Require structured reason and reviewer.

3. Recheck draft revision and selected membership under the writer before appending the decision and receipt. Competing stale reviewers get VERSION_CONFLICT.

4. A late submission or correction is a proposed change to a successor analysis. Preserve all prior report bytes and published calculations.

## Failures and evidence

Expected domain results include VERSION_CONFLICT, UNREVIEWED_CHANGE. Report affected records and input path where relevant. Version checks happen at commit. A rejected operation keeps the selected revision and published report. A completed operation records its command receipt and append-only audit event with the affected IDs.

Record input version, effective rules and result identity so the checker can reconstruct the outcome independently.
