# Exact analysis snapshot and statistics

| Boundary | Contract |
| --- | --- |
| Input | Pinned protocol, selected submissions and reviewed inclusion set |
| Output | One lab mean per assignment and exact summary |
| Requirement IDs | BA04, BA05, BA06 |
| Acceptance | [BA-A01](../acceptance-plan.md#ba-a01), [BA-A02](../acceptance-plan.md#ba-a02), [BA-A04](../acceptance-plan.md#ba-a04), [BA-A05](../acceptance-plan.md#ba-a05) |

```mermaid
flowchart TD
    IN["Pinned protocol, selected submissions and reviewed inclusion set"] --> Check{"Valid input and current revision?"}
    Check -->|No| Bad["Return explicit diagnostic"]
    Check -->|Yes| N0
    N0["Freeze one selected submission per assignment"] --> N1
    N1["Keep no-accepted-replicate separate from zero"] --> N2
    N2["Sort included lab fractions for median"] --> N3
    N3["Retain exact mean, median, squared deviations and variance"] --> OUT
    OUT["One lab mean per assignment and exact summary"]
```

## Processing

1. Freeze one selected submission per assignment. For each measurand/comparison group, convert each accepted replicate into its base unit and compute the exact arithmetic mean for its eligible laboratory. A group must contain at most one assignment per laboratory.

2. Keep no-accepted-replicate separate from zero. Apply only reviewed lab-value exclusions with reviewer and reason; never delete the evidence.

3. Sort included lab fractions for median. Use the middle value or mean of the two middle values. Compute sample variance as sum((x − mean)²)/(n − 1), undefined for n < 2. Mean and median are undefined for n = 0.

4. Retain exact mean, median, squared deviations and variance. For display use rational ties-to-even. Compute rounded square root by finding the integer floor on the scaled rational and comparing exactly to the squared midpoint.

## Failures and evidence

Expected domain results include UNDEFINED_N_ZERO, UNDEFINED_N_LT_TWO, EXCLUSION_NOT_REVIEWED. Report affected records and input path where relevant. Version checks happen at commit. A rejected operation keeps the selected revision and published report. A completed operation records its command receipt and append-only audit event with the affected IDs.

Record input version, effective rules and result identity so the checker can reconstruct the outcome independently.
