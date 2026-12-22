# Claim input definitions

What the OHIA claims translator will accept. These are inputs to a translator, not a standard. The X12 837 transaction is the master record of a claim: a FHIR claim is a copy of it or an input to it, and never replaces it. The "SHALL" rules below apply only to systems that use these definitions. The translator is not built yet.

## Scope

A submitter posts one `claim Bundle` to
`Claim/$submit`. The receiver routes it by claim type
and billing rail. Turning the claim into an X12 837 transaction is done downstream by a separate
translator; no X12 content is reproduced here.

| Actor | Requirements |
|---|---|
| Submitter | `ODE Claim Submitter` |
| Receiver | `ODE Claim Receiver` |

## One profile per claim type

Each claim type has its own profile, so that what is required is stated in the structure and
checked by any validator. There is no single profile with conditional rules.

| Profile | Claim type | Downstream | State |
|---|---|---|---|
| `ODEClaimBase` | (abstract) | | Shared core |
| `ODEOralClaim` | oral | 837D | Priority; fully constrained |
| `ODEProfessionalClaim` | professional | 837P | Scaffold |
| `ODEInstitutionalClaim` | institutional | 837I | Scaffold |

Every claim SHALL populate `meta.profile` with the profile it conforms to.

## What every claim carries

The billing rail actually used (`ODEBillingRail`), the
patient, insurer, billing provider, at least one diagnosis and at least one service line. When the
rail is `dental-for-medical`, the inextricable linkage is required.

## What an oral claim adds

- an ICD-10-CM diagnosis that links the dental service to the covered medical service;
- on each service line: a CDT code, a CPT or HCPCS code beside it, the KX modifier, and the tooth
  (ADA Universal Tooth Designation);
- the `inextricable linkage`.

The diagnosis and the CPT or HCPCS code are billing-time content. They may be added by a coding
service or a biller; the dentist's clinical system is not required to produce them.
