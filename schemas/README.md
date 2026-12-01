# JSON Schema catalogue

These version-1 formats describe the proposed wire and publication contracts. The application separately checks version references, unique keys, assigned roles and exact domain invariants.

| Schema | Purpose |
| --- | --- |
| [Command](command.schema.json) | Typed envelope for a version-controlled mutation. |
| [publication-manifest](publication-manifest.schema.json) | Shared outer package contract. Validate normalised relative paths with no traversal/symlinks, unique paths, complete SHA-256 and exact file lengths before selection. |
| [study](study.schema.json) | Fictional non-clinical inputs. Validate assignment and unit references, exact per-assignment replicate counts, unique IDs and linear correction chains in the application. Coordinator-only lab aliases are separate from this coded format. |
| [submission](submission.schema.json) | An immutable submission or correction. Replicate count comes from the pinned assignment. Nonnumeric statuses contain a reason and no magnitude. |
| [analysis-selection](analysis-selection.schema.json) | Pinned selected versions and reviewed inclusion. Application requires exactly one selected submission per selected assignment and one lab assignment per comparison group. |
| [coded-summary](coded-summary.schema.json) | Exact coded projection. Undefined n=0 mean/median and n<2 variance/deviation appear as null; the browser explains their reason. Never include the coordinator alias mapping. |

Use decimal strings for large integers. Fractions reduce to canonical numerator and positive denominator before storage or hashing. Imports report invalid types and missing fields without guessing defaults.
