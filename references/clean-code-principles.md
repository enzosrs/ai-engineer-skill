# Senior Engineer Coding & Bug-Fix Standards

## 1. Think Like a Staff Engineer Before Editing
- **Trace end-to-end before touching code:** Understand data flow from input boundary -> validation -> business state -> persistence/API -> UI rendering.
- **Fix root causes, never mask symptoms:** Never wrap broken logic in `try { ... } catch {}` or `any` casts to hide crashes. Ask *why* the invariant broke and enforce it at the boundary.
- **Design for failure & concurrency:**
  - Guard against double-submits, stale closures, out-of-order async responses (`AbortController` / request sequence IDs), and timer/listener leaks on unmount.
  - Protect state mutations, balances, and quotas with atomic DB operations and idempotency keys rather than read-then-write checks.
  - Handle empty arrays, `null`/`undefined`, non-numeric strings (`BigInt`, `JSON.parse`, `new URL`), network timeouts, and HTTP `4xx/5xx` HTML error pages explicitly.

## 2. Clean, Modular Architecture
- **Small, single-purpose units:** Split large functions/components into focused helpers with early returns (`<= 3` levels of nesting).
- **Zero duplicated business logic:** Parameterize differences in one shared helper or lookup table instead of duplicating logic across routes or 30s/1m/mobile/desktop variants.
- **Keep Next.js/React boundaries clean:** Keep heavy computation, secrets, and auth/entitlement checks on the server; keep `"use client"` leaves small and focused.
- **Comment the *why*, not the *what*:** Preserve existing documentation and add brief notes only for non-obvious invariants, ordering guarantees, or race conditions.

## 3. Honest Reporting Standard
- Cite only exact file paths, symbol names, behaviors, and test outputs directly observed in this session.
- Clearly separate verified facts from inferred behavior and untested scope.
- Never claim tests pass unless run **after** the final edit with all cases observed passing.
