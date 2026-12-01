# Browser and operations

A fictional precision workshop in Pune sends coded reference blocks to three imaginary measurement desks in Mysuru, Surat and Kochi. The published participant view uses the codes K1, K2 and K3.

## Complete walkthrough

Provide protocol authoring, coded assignment tracking, participant submission forms, conversion diagnostics, an inclusion-review screen and a report comparison view. A chart is optional; the exact underlying table is mandatory. An undefined statistic must display as undefined with its reason. Revising an exclusion should show which laboratory values and report statistics would change before publication.

K1 records 1 mm twice. K2 records 0.2 cm once, which converts exactly to 2 mm. K3 records 3 mm three times. The laboratory values are 1, 2 and 3 mm. The mean, median and sample deviation are 2, 2 and 1 mm. The different replicate counts do not change the weighting.

Use clearly labelled tables and accessible keyboard controls. Every reported total opens its input rows and decisions. Distinguish pending, stale, blocked and accepted state. A reload looks up the stored command receipt before permitting a replacement action. Display Indian context naturally while leaving stored identifiers, exact quantities and UTC canonical forms unchanged.

## Failure and recovery walkthrough

Accept a coded submission, drop its response and retry the same command. Then race two review decisions from the same analysis revision. Kill the process immediately before and after the selected-package transaction. Recovery keeps the earlier report or the complete successor and its receipt, never a mixed inclusion set.

```mermaid
stateDiagram-v2
    [*] --> QUEUED
    QUEUED --> RUNNING
    RUNNING --> VALIDATING
    VALIDATING --> COMPLETE: verified selection
    VALIDATING --> FAILED: blocker or digest mismatch
    RUNNING --> CANCELLED: safe cancellation
    RUNNING --> FAILED: interruption or limit
```

## Offline operation

Use one local process and plain local assets. Inventory installed Python and SQLite on the target Linux machine before implementation. Keep expensive work outside write transactions. Default at most two workers and 1 GiB peak RSS. Limit admission and bound import size, tree or record expansion and output. Report a limit rather than a partial published result.

Build exports under job-specific staging, calculate SHA-256, flush files, and verify all digests before selection. A database transaction references complete immutable bytes and records command receipt and audit. After restart discard orphan staging only after checking the selected manifest and current worker ownership. Never repair a missing selected file by guessing its content.

Use the SQLite backup API for a consistent database snapshot and pin referenced files during copying. Restore into an empty directory, verify schema, foreign keys, digests and domain invariants, then admit writes. Record filesystem and durability assumptions. Test process interruption at controlled boundaries.

Record actual machine, interpreter, fixture size, five measured runs, median, slowest run and peak RSS. Preserve failing fixtures and seeds. No runtime or launch command is delivered with this design baseline.
