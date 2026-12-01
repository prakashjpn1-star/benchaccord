# Requirement traceability

The requirement and check IDs are those in the source chapter. All listed checks are planned.

| Requirement | Expected behaviour | Design | Acceptance checks |
| --- | --- | --- | --- |
| BA01 | Define and validate protocols, measurands, rational units, replicate counts and allowed result statuses. | [Protocol and units](design/protocol.md) | BA-A01, BA-A02 |
| BA02 | Create coded assignments without duplicate sample/participant obligations, preserving a coordinator-only alias mapping in the workflow. | [Coded assignments and participant desk](design/assignments.md) | BA-A03 |
| BA03 | Collect versioned replicates and method notes; participant views expose only their own pending data before publication. | [Coded assignments and participant desk](design/assignments.md), [Replicates and correction history](design/submissions.md) | BA-A03 |
| BA04 | Convert units exactly and distinguish invalid, missing and below-range results from accepted numeric measurements. | [Protocol and units](design/protocol.md), [Exact analysis snapshot and statistics](design/statistics.md), [Replicates and correction history](design/submissions.md) | BA-A01, BA-A02 |
| BA05 | Freeze analysis membership and compute one equally weighted laboratory value per assignment before cross-laboratory statistics. | [Exact analysis snapshot and statistics](design/statistics.md) | BA-A02, BA-A04 |
| BA06 | Require reviewed exclusion decisions and display their effect on the comparison population without deleting original measurements. | [Analysis review and revision impact](design/review.md), [Exact analysis snapshot and statistics](design/statistics.md) | BA-A04, BA-A05 |
| BA07 | Handle late and corrected submissions as reviewable analysis changes, preserving all published snapshots. | [Analysis review and revision impact](design/review.md), [Replicates and correction history](design/submissions.md) | BA-A05 |
| BA08 | Provide coded participant reports and a reviewer view that explains selected versions, conversions and exclusions. | [Coded assignments and participant desk](design/assignments.md), [Reports and reproducible publication](design/publication.md), [Analysis review and revision impact](design/review.md) | BA-A03, BA-A06 |
| BA09 | Apply concurrent-review checks, retry-safe submission and interruption recovery through the common protocol. | [Reports and reproducible publication](design/publication.md), [Analysis review and revision impact](design/review.md), [Replicates and correction history](design/submissions.md) | BA-A07 |
| BA10 | Publish a reproducible report package with protocol, coded assignments, chosen submissions, inclusion decisions and calculation configuration. | [Reports and reproducible publication](design/publication.md) | BA-A06, BA-A08 |

The [engineering contracts](engineering-contracts.md) cover offline operation, collaboration, acceptance evidence and recovery across every component.
