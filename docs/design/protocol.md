# Protocol and units

| Boundary | Contract |
| --- | --- |
| Input | Protocol specification and exact units |
| Output | Frozen protocol revision or field diagnostics |
| Requirement IDs | BA01, BA04 |
| Acceptance | [BA-A01](../acceptance-plan.md#ba-a01), [BA-A02](../acceptance-plan.md#ba-a02) |

```mermaid
flowchart TD
    IN["Protocol specification and exact units"] --> Check{"Valid input and current revision?"}
    Check -->|No| Bad["Return explicit diagnostic"]
    Check -->|Yes| N0
    N0["Require nonempty measurands, declared base units and positive rational conversion factors"] --> N1
    N1["Define the allowed replicate count per assignment or protocol rule before opening"] --> N2
    N2["Parse signed exact decimals as integer coefficients over powers of ten"] --> N3
    N3["Reject invalid input before selection"] --> OUT
    OUT["Frozen protocol revision or field diagnostics"]
```

## Processing

1. Require nonempty measurands, declared base units and positive rational conversion factors. Keep each unit within its measurand dimension and require base factor 1.

2. Define the allowed replicate count per assignment or protocol rule before opening. Validate status and magnitude independently. A missing, below-range or rejected replicate carries no numeric value.

3. Parse signed exact decimals as integer coefficients over powers of ten. Convert accepted values using reduced fractions. Preserve original unit and input text.

4. Reject invalid input before selection. Open assignments only after freezing the selected protocol revision.

## Failures and evidence

Expected domain results include INCOMPATIBLE_UNIT, REPLICATE_COUNT, INVALID_STATUS. Report affected records and input path where relevant. Version checks happen at commit. A rejected operation keeps the selected revision and published report. A completed operation records its command receipt and append-only audit event with the affected IDs.

Record input version, effective rules and result identity so the checker can reconstruct the outcome independently.
