# BenchAccord source chapter

## Purpose and intended users

BenchAccord is a workspace for organising fictional interlaboratory measurement comparisons on manufactured reference objects. It is for study coordinators, participating desks and independent reviewers. Coordinators define what is being measured, distribute coded samples, collect structured results and publish a comparison after review. The challenging part is preserving blinding and reproducibility while handling unit conversion, repeated measurements, late corrections and decisions to exclude a result.

## Complete workflow and core records

A coordinator defines a study protocol and generates coded sample assignments for fictional laboratories. Participant desks submit measurements and supporting method notes without seeing other submissions. The coordinator freezes the submission set, runs validation and publishes a draft comparison. Reviewers inspect exclusions and corrections before a final package is released. Participants then see their coded result against the selected comparison population.

Core records are protocol revision, laboratory alias, reference object, coded assignment, measurement submission, unit definition, replicate, correction, exclusion decision, analysis snapshot and report. The mandatory example measures dimensions or mass of invented metal blocks. No biological, clinical or safety data is involved. Blinding is a workflow rule, not a new cryptographic or security project.

## Exact domain contracts

Each measurand declares a base unit and exact rational conversion factors for supported units. Converted values use rational arithmetic; round only when rendering a declared number of decimal places using ties-to-even. Missing, below-range and rejected values are explicit statuses, never numeric zero. Replicates remain separate records. The laboratory's submitted value is the arithmetic mean of its accepted replicates, giving each eligible laboratory one value in the cross-laboratory summary.

The mandatory statistical report contains the laboratory values, count, arithmetic mean, median and sample standard deviation. Standard deviation is undefined when fewer than two laboratory values remain. Median of an even count is the arithmetic mean of the two central values. Store exact rational means and squared deviations; the displayed square root may use a declared decimal precision. No automatic outlier deletion or professional conformity verdict is required.

A protocol freezes before assignments open. Submission corrections are new versions and must identify the superseded version. An analysis snapshot selects one submission version per assignment and a reviewed inclusion set. Excluding a value requires a reason and reviewer decision. A post-freeze correction creates a new analysis revision; a published report cannot silently recompute itself from the latest submissions.

## Mandatory functional requirements

- BA01 Define and validate protocols, measurands, rational units, replicate counts and allowed result statuses. (A01, A02)

- BA02 Create coded assignments without duplicate sample/participant obligations, preserving a coordinator-only alias mapping in the workflow. (A03)

- BA03 Collect versioned replicates and method notes; participant views expose only their own pending data before publication. (A03)

- BA04 Convert units exactly and distinguish invalid, missing and below-range results from accepted numeric measurements. (A01, A02)

- BA05 Freeze analysis membership and compute one equally weighted laboratory value per assignment before cross-laboratory statistics. (A02, A04)

- BA06 Require reviewed exclusion decisions and display their effect on the comparison population without deleting original measurements. (A04, A05)

- BA07 Handle late and corrected submissions as reviewable analysis changes, preserving all published snapshots. (A05)

- BA08 Provide coded participant reports and a reviewer view that explains selected versions, conversions and exclusions. (A03, A06)

- BA09 Apply concurrent-review checks, retry-safe submission and interruption recovery through the common protocol. (A07)

- BA10 Publish a reproducible report package with protocol, coded assignments, chosen submissions, inclusion decisions and calculation configuration. (A06, A08)

## Browser experience

Provide protocol authoring, coded assignment tracking, participant submission forms, conversion diagnostics, an inclusion-review screen and a report comparison view. A chart is optional; the exact underlying table is mandatory. An undefined statistic must display as undefined with its reason. Revising an exclusion should show which laboratory values and report statistics would change before publication.

## Acceptance cases

- BA-A01 Import incompatible units, incorrect replicate counts and missing-status values. Reject invalid batches and never substitute zeros for missing results.

- BA-A02 Independently calculate conversions and summaries using exact fractions. Laboratory means of 1, 2 and 3 give mean 2, median 2 and sample standard deviation 1; differing replicate counts must not weight one laboratory more heavily.

- BA-A03 Open participant and coordinator browser sessions. Verify coded assignment visibility, own-submission limits and the release of only the intended coded comparison after publication.

- BA-A04 Enumerate small replicate populations with a separate calculator and compare selected laboratory means, even-count median and undefined deviation for fewer than two values.

- BA-A05 Freeze a report, exclude one value with review and submit a later correction. Each action produces a distinct reviewable analysis revision; earlier published statistics remain unchanged.

- BA-A06 Generate participant and full reviewer reports from the same snapshot. Their shared coded values and statistics agree, while participant output omits the alias mapping.

- BA-A07 Race two exclusion decisions and retry a submission after a lost response. Only current revisions commit, and process termination cannot create a half-selected analysis.

- BA-A08 Restore a published package and reproduce every converted value, selected replicate, inclusion decision and displayed statistic to its declared precision.

## Delivery milestones and growth

Start with protocol validation, rational units and an independent calculator. Add coded assignments and participant forms, then frozen analysis, reviewed exclusions and correction handling. Finish participant reports, concurrent review and recovery. Target 200 fictional laboratories, 100 measurands and 200,000 replicates, with one full analysis below ten seconds. Optional growth includes explicitly defined uncertainty budgets and repeated comparison rounds, each requiring new mathematical contracts rather than implied standards compliance.
