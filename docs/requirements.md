# Product and software requirements

Compare measurements of fictional metal reference blocks across participating desks. Each laboratory contributes one value, and every converted replicate, exclusion and correction can be traced to its original submission.

A fictional precision workshop in Pune sends coded reference blocks to three imaginary measurement desks in Mysuru, Surat and Kochi. The published participant view uses the codes K1, K2 and K3.

| Role | Responsibility |
| --- | --- |
| Coordinator | Authors the protocol, manages private aliases and freezes selected submissions. |
| Participant | Sees its own assignments and submissions before publication and its authorised coded comparison afterwards. |
| Reviewer | Explains included values, independently reviews exclusions and approves a snapshot. Reviewer output can contain the additional evidence granted by the coordinator. |

## Functional requirements

| ID | Required behaviour | Acceptance |
| --- | --- | --- |
| BA01 | Define and validate protocols, measurands, rational units, replicate counts and allowed result statuses. | [BA-A01](acceptance-plan.md#ba-a01), [BA-A02](acceptance-plan.md#ba-a02) |
| BA02 | Create coded assignments without duplicate sample/participant obligations, preserving a coordinator-only alias mapping in the workflow. | [BA-A03](acceptance-plan.md#ba-a03) |
| BA03 | Collect versioned replicates and method notes; participant views expose only their own pending data before publication. | [BA-A03](acceptance-plan.md#ba-a03) |
| BA04 | Convert units exactly and distinguish invalid, missing and below-range results from accepted numeric measurements. | [BA-A01](acceptance-plan.md#ba-a01), [BA-A02](acceptance-plan.md#ba-a02) |
| BA05 | Freeze analysis membership and compute one equally weighted laboratory value per assignment before cross-laboratory statistics. | [BA-A02](acceptance-plan.md#ba-a02), [BA-A04](acceptance-plan.md#ba-a04) |
| BA06 | Require reviewed exclusion decisions and display their effect on the comparison population without deleting original measurements. | [BA-A04](acceptance-plan.md#ba-a04), [BA-A05](acceptance-plan.md#ba-a05) |
| BA07 | Handle late and corrected submissions as reviewable analysis changes, preserving all published snapshots. | [BA-A05](acceptance-plan.md#ba-a05) |
| BA08 | Provide coded participant reports and a reviewer view that explains selected versions, conversions and exclusions. | [BA-A03](acceptance-plan.md#ba-a03), [BA-A06](acceptance-plan.md#ba-a06) |
| BA09 | Apply concurrent-review checks, retry-safe submission and interruption recovery through the common protocol. | [BA-A07](acceptance-plan.md#ba-a07) |
| BA10 | Publish a reproducible report package with protocol, coded assignments, chosen submissions, inclusion decisions and calculation configuration. | [BA-A06](acceptance-plan.md#ba-a06), [BA-A08](acceptance-plan.md#ba-a08) |

## Runtime and quality

The reference deployment is a single offline Linux desktop with a confirmed preinstalled Python standard-library runtime, SQLite and local browser assets. Multiple user windows share server-side application operations. The headless test interface uses the same application.

200 fictional laboratories, 100 measurands and 2,00,000 replicates. Target a full analysis under ten seconds on the recorded desktop. Target peak process memory at most 1 GiB and at most two background workers. The performance targets will be measured after development.

Version identifiers and pinned inputs are part of every completed report. Import preview cannot change selected state. Commands record exact receipts and expected revisions. Publication must survive process interruption and backups must verify every referenced attachment. Fictional data and defined workflow rules are mandatory.

## Release slices

Start with protocol validation, rational units and an independent calculator. Add coded assignments and participant forms, then frozen analysis, reviewed exclusions and correction handling. Finish participant reports, concurrent review and recovery. Target 200 fictional laboratories, 100 measurands and 200,000 replicates, with one full analysis below ten seconds. Optional growth includes explicitly defined uncertainty budgets and repeated comparison rounds, each requiring new mathematical contracts rather than implied standards compliance.
