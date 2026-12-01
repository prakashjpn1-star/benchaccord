# Local JSON API

The proposed routes share the /v1 prefix and listen on loopback. Every session resolves a local actor and role on the server.

| Method | Route | Purpose |
| --- | --- | --- |
| POST | /protocols/preview | Validate protocol and unit table without a write. |
| POST | /protocols/{id}/freeze | Freeze the exact authored revision. |
| POST | /protocols/{id}/assignments | Create unique coded obligations. |
| GET | /assignments | Read role-scoped assignments. |
| POST | /assignments/{id}/submissions | Append submission or correction. |
| POST | /analyses | Create a pinned analysis selection. |
| POST | /analyses/{id}/exclusions | Record reviewer decision. |
| POST | /analyses/{id}/publish | Select a complete reproducible package. |
| GET | /reports/{id} | Read the participant or reviewer projection. |

GET /commands/{command_id} reconciles a pending browser mutation. GET /jobs/{job_id} returns stage, processed and total units, status, source revision and final result reference. POST /jobs/{job_id}/cancel requests cancellation before selection.

Use the [command envelope](../schemas/command.schema.json) for mutations. The service binds its actor and target independently, canonicalises the typed payload and verifies command receipt identity before applying a fresh change. A duplicate ID plus identical digest returns the original outcome. A duplicate ID plus different input returns COMMAND_CONFLICT. Compare expected_revision after acquiring the writer and return VERSION_CONFLICT if it changed.

Use 400 for malformed JSON, 403 for actor/role mismatch, 404 for an absent permitted resource, 409 for state conflict, 422 for domain validation, 413 for a configured size limit and 503 for busy admission. Every error has code, message, relevant IDs, field path if available and current revision when permitted. List reads use a bounded cursor tied to a pinned selected revision.
