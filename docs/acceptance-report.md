# Acceptance evidence

This is the design baseline. Each check is scheduled for the application implementation stage. Store the actual command, input/build digests, seed, expected result, observed result and evidence path when a check is run. Use the [evidence schema](../schemas/shared/acceptance-evidence.schema.json).

| Check | Required result | Status | Observed evidence |
| --- | --- | --- | --- |
| BA-A01 | Import incompatible units, incorrect replicate counts and missing-status values. Reject invalid batches and never substitute zeros for missing results. | NOT RUN | Pending implementation |
| BA-A02 | Independently calculate conversions and summaries using exact fractions. Laboratory means of 1, 2 and 3 give mean 2, median 2 and sample standard deviation 1; differing replicate counts must not weight one laboratory more heavily. | NOT RUN | Pending implementation |
| BA-A03 | Open participant and coordinator browser sessions. Verify coded assignment visibility, own-submission limits and the release of only the intended coded comparison after publication. | NOT RUN | Pending implementation |
| BA-A04 | Enumerate small replicate populations with a separate calculator and compare selected laboratory means, even-count median and undefined deviation for fewer than two values. | NOT RUN | Pending implementation |
| BA-A05 | Freeze a report, exclude one value with review and submit a later correction. Each action produces a distinct reviewable analysis revision; earlier published statistics remain unchanged. | NOT RUN | Pending implementation |
| BA-A06 | Generate participant and full reviewer reports from the same snapshot. Their shared coded values and statistics agree, while participant output omits the alias mapping. | NOT RUN | Pending implementation |
| BA-A07 | Race two exclusion decisions and retry a submission after a lost response. Only current revisions commit, and process termination cannot create a half-selected analysis. | NOT RUN | Pending implementation |
| BA-A08 | Restore a published package and reproduce every converted value, selected replicate, inclusion decision and displayed statistic to its declared precision. | NOT RUN | Pending implementation |

For performance, record the actual desktop, interpreter, fixture size and shape, configured limits, five runs, the median, slowest result and peak RSS. Preserve failures and interrupted runs with their status. Commands and evidence remain pending until the runtime and independent checker exist.
