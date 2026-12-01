-- Proposed BenchAccord v1 SQLite structure. Enable foreign_keys on every connection.
PRAGMA foreign_keys = ON;

CREATE TABLE protocol_revision (
    protocol_revision_id TEXT PRIMARY KEY,
    predecessor_id TEXT REFERENCES protocol_revision,
    canonical_json TEXT NOT NULL,
    content_sha256 TEXT NOT NULL UNIQUE,
    frozen_at_utc_ms INTEGER
);
CREATE TABLE laboratory_alias (
    alias_id TEXT PRIMARY KEY,
    private_label TEXT NOT NULL
);
CREATE TABLE assignment (
    assignment_id TEXT PRIMARY KEY,
    protocol_revision_id TEXT NOT NULL REFERENCES protocol_revision,
    sample_id TEXT NOT NULL,
    comparison_group_id TEXT NOT NULL,
    alias_id TEXT NOT NULL REFERENCES laboratory_alias,
    lab_code TEXT NOT NULL,
    measurand_id TEXT NOT NULL,
    required_replicates INTEGER NOT NULL CHECK (required_replicates > 0),
    UNIQUE(protocol_revision_id, sample_id, alias_id, measurand_id),
    UNIQUE(protocol_revision_id, comparison_group_id, alias_id, measurand_id)
);
CREATE TABLE submission_revision (
    submission_revision_id TEXT PRIMARY KEY,
    assignment_id TEXT NOT NULL REFERENCES assignment,
    version INTEGER NOT NULL CHECK (version > 0),
    supersedes_id TEXT UNIQUE REFERENCES submission_revision,
    method_note TEXT NOT NULL,
    UNIQUE(assignment_id, version),
    UNIQUE(assignment_id, submission_revision_id)
);
CREATE TABLE replicate (
    submission_revision_id TEXT NOT NULL REFERENCES submission_revision,
    replicate_id TEXT NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('ACCEPTED','MISSING','BELOW_RANGE','REJECTED')),
    original_unit_id TEXT,
    original_decimal TEXT,
    reason TEXT,
    PRIMARY KEY(submission_revision_id, replicate_id),
    CHECK ((status = 'ACCEPTED' AND original_unit_id IS NOT NULL AND original_decimal IS NOT NULL AND reason IS NULL)
        OR (status <> 'ACCEPTED' AND original_unit_id IS NULL AND original_decimal IS NULL AND reason IS NOT NULL))
);
CREATE TABLE analysis_revision (
    analysis_id TEXT PRIMARY KEY,
    protocol_revision_id TEXT NOT NULL REFERENCES protocol_revision,
    predecessor_id TEXT REFERENCES analysis_revision,
    state TEXT NOT NULL CHECK (state IN ('DRAFT','FROZEN','REVIEWED','PUBLISHED')),
    revision INTEGER NOT NULL CHECK (revision > 0)
);
CREATE TABLE reviewed_exclusion (
    exclusion_id TEXT PRIMARY KEY,
    analysis_id TEXT NOT NULL REFERENCES analysis_revision,
    assignment_id TEXT NOT NULL,
    submission_revision_id TEXT NOT NULL,
    reviewer_id TEXT NOT NULL,
    reason TEXT NOT NULL,
    FOREIGN KEY(assignment_id, submission_revision_id)
        REFERENCES submission_revision(assignment_id, submission_revision_id),
    UNIQUE(analysis_id, assignment_id)
);
CREATE TABLE analysis_member (
    analysis_id TEXT NOT NULL REFERENCES analysis_revision,
    assignment_id TEXT NOT NULL,
    submission_revision_id TEXT NOT NULL,
    exclusion_id TEXT REFERENCES reviewed_exclusion,
    PRIMARY KEY(analysis_id, assignment_id),
    FOREIGN KEY(assignment_id, submission_revision_id)
        REFERENCES submission_revision(assignment_id, submission_revision_id)
);
CREATE TABLE report_projection (
    analysis_id TEXT NOT NULL REFERENCES analysis_revision,
    projection TEXT NOT NULL CHECK (projection IN ('PARTICIPANT','REVIEWER')),
    content_sha256 TEXT NOT NULL,
    manifest_sha256 TEXT NOT NULL,
    PRIMARY KEY(analysis_id, projection)
);
CREATE TABLE command_receipt (
    command_id TEXT PRIMARY KEY,
    actor_id TEXT NOT NULL,
    payload_sha256 TEXT NOT NULL,
    accepted_revision INTEGER NOT NULL,
    outcome_json TEXT NOT NULL
);
CREATE TABLE audit_event (
    sequence INTEGER PRIMARY KEY,
    command_id TEXT NOT NULL REFERENCES command_receipt,
    event_kind TEXT NOT NULL,
    event_json TEXT NOT NULL
);
PRAGMA user_version = 1;
