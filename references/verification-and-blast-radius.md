# Verification & Blast-Radius Audit

## 1. Pre-Edit Checklist
- [ ] Searched for the target symbol, styles, and all call sites (`rg`).
- [ ] Read the exact lines being changed plus surrounding context, types, and tests.
- [ ] Identified existing tests and responsive breakpoints affected.

## 2. Post-Edit Blast-Radius Check (Did Anything Else Break?)
1. **Diff Audit (`git diff`):**
   - Are every modified file and line strictly part of the user's request?
   - Were any unrelated comments, docstrings, or formatting touched? If yes, revert those hunks.
   - Any leftover `console.log`, temporary files, or unused imports?
2. **Caller & Contract Audit:**
   - If you changed a function signature, return type, API response shape, DB column, CSS token, or storage key, did you search for **every** consumer across backend, frontend, tests, and config?
   - Do shared constants/enums match on both sides of API boundaries?
3. **Edge-Case & Failure-Path Audit:**
   - What happens on empty input, `null`/`undefined`, network failure, HTTP `4xx`/`5xx`, or duplicate/concurrent triggers?
   - Are cleanup hooks (`finally`, `clearInterval`, `AbortController`, DB transaction rollback) intact?
4. **UI, Responsiveness & Performance Audit (When UI Touched):**
   - Verified zero console errors, zero React hydration mismatches, and zero 404 assets.
   - Verified zero horizontal overflow and clean touch targets across mobile (`375px`), tablet (`768px`), and desktop (`1440px`).
   - Verified loading, empty, and error states render cleanly with no layout shift (CLS).
5. **Execution Gate (After Final Edit):**
   - Targeted unit/integration/E2E tests pass.
   - Typecheck (`tsc --noEmit` / `pyright`) passes.
   - Lint and production build (`npm run build`) succeed without new errors.
   - If a check could not be run, state **exactly** what was not run and why.
