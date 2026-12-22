# ode-claims-translator

The future home of the OHIA claims translator: a FHIR claim in, an X12 837 transaction out, routed by billing rail.

**State (2026-12-22): there is no translator yet.** This repository holds its input definitions: the FHIR claim profiles the translator will accept. The X12 837 transaction is the master record of a claim.

These definitions are a translator's input. They are not a standard and not an implementation guide.

## What it is for

1. Give a choice for submitting ordinary dental claims on FHIR.
2. Translate dental services that are billed to medical.

## What is here

| Path | What it is |
|---|---|
| `input/fsh/` | Claim input profiles, value sets, the `Claim/$submit` operation, submitter and receiver capability statements, examples |
| `docs/claim-inputs.md` | What the input definitions require |
| `scripts/build.sh` | Compiles the definitions and validates every example |

Billing rail and inextricable linkage are defined once, in the referral guide ([`ode-ig`](https://github.com/lp-digitalhealth/ode-ig)), and reused here. A claim points at its referral.

## Build

Needs Node.js 20+, SUSHI, Java 17+ and the [HL7 validator](https://github.com/hapifhir/org.hl7.fhir.core/releases/latest) jar.

1. Build `ode-ig` with the IG Publisher (see its README). This puts its package in the local FHIR cache as `hl7.fhir.us.ode#dev`.
2. Run:

```bash
VALIDATOR=/path/to/validator_cli.jar scripts/build.sh
```

The build needs no terminology server, so codes from CDT, CPT, HCPCS and ICD-10-CM are not checked.

## Gaps

- No profile for a plain dental-benefit claim (objective 1).
- The professional and institutional claim profiles are scaffolds.
- The `Claim/$submit` response is not profiled.
- No automated build on pull requests: the referral guide's package has to be built first.

## Licensed content

CDT (American Dental Association), CPT (American Medical Association) and X12 are licensed works. This repository is public: **never commit an X12 layout, map or code list**, or a list of CDT or CPT codes.
