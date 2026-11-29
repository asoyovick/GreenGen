-- Best-effort rollback: map extended statuses to running before restoring old constraint.
UPDATE jobs SET status='running' WHERE status IN ('retrieving','analysing');
UPDATE investigation_executions SET status='running' WHERE status IN ('retrieving','analysing');

ALTER TABLE investigation_executions DROP CONSTRAINT IF EXISTS investigation_executions_status_chk;
ALTER TABLE investigation_executions ADD CONSTRAINT investigation_executions_status_chk
  CHECK (status IN ('pending','queued','running','completed','failed'));

ALTER TABLE jobs DROP CONSTRAINT IF EXISTS jobs_status_chk;
ALTER TABLE jobs ADD CONSTRAINT jobs_status_chk
  CHECK (status IN ('pending','queued','running','completed','failed'));
