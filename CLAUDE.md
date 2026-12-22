# CLAUDE.md — ode-claims-translator

Read `README.md` first.

## Rules

- **Never call this work an "IG" or "implementation guide".** It is a translator's input. It must not read as competing with Da Vinci or X12.
- **One system for the dentist.** Referrals and claims sit behind one server address; a claim points at its referral. Billing rail and linkage are defined in `ode-ig` and reused; never redefine the extensions here. The invariant `ode-linkage-1` is repeated in `input/fsh/profiles.fsh` because invariants cannot be imported: keep it the same as in `ode-ig`.
- **The X12 837 transaction is the master record of a claim.** A FHIR claim is a copy of it or an input to it.
- **Public repository.** No X12 layout, maps or code lists. No CDT or CPT lists. No server addresses, tokens, real patient data or contact details.
- **No new CDT codes** in examples without the product owner's approval.
- Work waiting on the owner: an X12 licence that covers building and distributing the translator.

## How work is done

- Every change has an **issue**, a **branch** (`<type>/<issue-number>-<short-description>`, or `claude/<session-name>`) and a **draft pull request** that links the issue. Nothing is committed to `main` directly.
- Merge to `main` only when the owner says so, each time.
- Run `scripts/build.sh` after every change. SUSHI and every example must have 0 errors. Report what you ran and what you did not.
