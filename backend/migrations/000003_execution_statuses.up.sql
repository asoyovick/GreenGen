-- Extend execution/job status values for async workflow visibility (issue #042).
ALTER TABLE investigation_executions DROP CONSTRAINT IF EXISTS investigation_executions_status_chk;
ALTER TABLE investigation_executions ADD CONSTRAINT investigation_executions_status_chk
  CHECK (status IN ('pending','queued','retrieving','analysing','running','completed','failed'));

ALTER TABLE jobs DROP CONSTRAINT IF EXISTS jobs_status_chk;
ALTER TABLE jobs ADD CONSTRAINT jobs_status_chk
  CHECK (status IN ('pending','queued','retrieving','analysing','running','completed','failed'));
