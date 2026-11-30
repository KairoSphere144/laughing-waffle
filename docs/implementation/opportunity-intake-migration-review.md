# Opportunity intake migration and acceptance plan

**Target baseline:** `main` at `3b6975df45569570c174bd00ebb2cdddd3b7e035`  
**Status:** Proposed / review only. No migration has been applied.  
**Scope:** Repair the two stale unit-test expectations introduced by the intake model and prepare a forward-only schema migration for the current adapter contract.

## Root cause verified from CI

Workflow run [46232234431](https://github.com/KairoSphere144/laughing-waffle/actions/runs/46232234431) checked out the exact target commit and reported 23 passing, 2 failing tests:

1. `tests/domain.test.js` — exact deep equality expected the pre-intake six-field object; `createOpportunity()` now returns normalized intake properties and explicit unknown defaults.
2. `tests/opportunities.test.js` — insert expectation omitted the mapped intake columns; `toRow()` now includes them.

These are test-contract failures, not evidence that the database supports the new fields.

## Migration contents

File: `supabase/migrations/20261130013200_add_opportunity_intake_fields.sql`

- Add nullable organization/contact/source/problem/current-process/impact/outcome and date fields.
- Add `urgency` and `problem_duration` with explicit defaults and allowed-value checks.
- Relax `amount` from NOT NULL because the domain deliberately treats an unknown amount as NULL. The existing positive-value check remains; PostgreSQL CHECK permits NULL unless separately constrained.
- Preserve the existing table, records, primary/foreign keys, owner RLS policies and grants. No row backfill or policy change is included.
- Version uses a 14-digit timestamp newer than the latest recorded remote migration. Constraints are added idempotently by name. Before applying, inspect existing values and confirm no pre-existing partial columns/constraints conflict.

## Pre-apply review (read-only)

1. Confirm the target Supabase project/ref and that the live table still matches the inspected eight-column baseline.
2. Record row count; confirm no data will be dropped or rewritten.
3. Inspect existing table grants, RLS enabled state and select/insert/update/delete policies. Save definitions for comparison.
4. Confirm the 11 intake columns are absent, or reconcile any partial deployment rather than blindly applying.
5. Check `amount` nullability and the existing amount check constraint.
6. Review migration SQL and checksum on the proposed PR branch.

## Test plan

### Unit/adapter (CI)

- `npm ci`
- `npm test`
- `npm run build`

Tests must prove:
- Domain defaults produce `NULL` for unknown optional text/date fields and `unknown` for urgency/duration.
- Intake strings trim; enum values normalize; invalid enum/date values reject before database writes.
- Adapter insert/update map each camelCase field to the correct snake_case column.
- Blank/unknown amount remains `NULL` in the domain and adapter payload.

### Migration test in disposable/local Supabase

1. Apply the migration to a disposable copy of the original schema only.
2. Verify all 11 columns exist with expected data types, nullability and defaults.
3. Verify urgency accepts only `unknown|low|normal|high|critical`; duration accepts only `unknown|one_off|recurring`.
4. Verify a record with unknown amount and blank optional intake values inserts successfully.
5. Verify a complete synthetic intake record inserts and updates with dates and enums.
6. Verify existing row count and values are unchanged; no backfill occurred.
7. Verify the original owner policies and grants are unchanged and RLS remains enabled.
8. With two test users, prove user A can CRUD their own row but cannot select/update/delete user B's row. Test via authenticated API clients, not service-role bypass.
9. Roll back/discard the disposable database and retain test output.

## Post-approval production sequence (not authorized by this task)

- Back up/confirm recovery point and target environment.
- Apply the migration using the approved migration mechanism; do not execute manually in production.
- Verify schema, policy/grant diff and row count immediately after.
- Run authenticated smoke tests with two test users.
- Only then consider a separate, approval-gated deployment of the application commit.

## Acceptance gate

The PR is ready for human review when the exact head has green CI tests/build, the migration is additive and reviewed, the adapter/schema contract is aligned, and the test plan is complete. A green unit/build run alone does not prove production database compatibility or RLS isolation.
