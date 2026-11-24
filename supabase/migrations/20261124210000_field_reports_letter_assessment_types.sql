-- William 2026-11-24: letters and assessment reports must not be labeled "Field Report".
-- Adds two report types to field_reports: 'letter' (e.g. Terrazas Drop Close-Out)
-- and 'assessment' (e.g. Echo Brickell Water PRV Assessment Report).
alter table public.field_reports drop constraint if exists field_reports_report_type_check;
alter table public.field_reports add constraint field_reports_report_type_check
  check (report_type in ('field_observation','special_inspection','daily_report','letter','assessment'));
