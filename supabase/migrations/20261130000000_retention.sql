-- Retention: the history is kept 7 days (it was 30: ~590 MB, more than the network itself) and pg_cron's own run log
-- 1 day (the poller runs every 10 s: ~8,600 rows a day, never trimmed, 79 MB in two months).
-- `cron.schedule` with an existing name replaces that job, so this is safe to run on a project already patched by hand.
-- A delete does not give space back to the disk: after shrinking the retention on a big table, `cluster` it once.

select cron.schedule('cleanup-history', '29 3 * * *', $$
  delete from history.trip_run where service_date < current_date - 7;
$$);

select cron.schedule('cleanup-cron', '41 3 * * *', $$
  delete from cron.job_run_details where end_time < now() - interval '1 day';
$$);
