// The patient and referral are copies of the referral guide's examples, so that the claim
// Bundle is complete on its own.

Instance: example-patient
InstanceOf: $ucPatient
Title: "Example patient"
Description: "A synthetic patient for the ODE examples."
Usage: #example
* identifier.system = "https://example.org/fhir/mrn"
* identifier.value = "ODE-EX-0001"
* name.family = "Example"
* name.given = "Angela"
* gender = #female
* birthDate = "1961-04-12"

Instance: example-m2d-referral-dialysis
InstanceOf: ODEMedicalToDentalReferral
Title: "Example: pre-transplant oral evaluation referral"
Description: "A nephrology practice refers a dialysis patient for an oral evaluation before transplant. No CPT or HCPCS code describes the service, so the code is text. The anticipated rail is dental-for-medical, so the inextricable linkage is present."
Usage: #example
* extension[billingRail].valueCodeableConcept = ODEBillingRailCS#dental-for-medical
* extension[inextricableLinkage].extension[coveredServiceCategory].valueCodeableConcept = ODEInextricableLinkageCategory#dialysis-esrd
* extension[inextricableLinkage].extension[linkingDiagnosis].valueCodeableConcept = $icd10#N18.6 "End stage renal disease"
* extension[inextricableLinkage].extension[attestation].valueBoolean = true
* identifier[referralId].value = "REF-EX-001"
* status = #active
* intent = #order
* category[referral] = $sct#103696004 "Patient referral to specialist"
* code.text = "Pre-transplant oral evaluation"
* subject = Reference(example-patient)
* authoredOn = "2027-02-02T11:00:00-05:00"
* requester.display = "Example nephrologist"
* reasonCode[icd10] = $icd10#N18.6 "End stage renal disease"

Instance: example-insurer
InstanceOf: $ucOrganization
Title: "Example insurer"
Description: "A synthetic medical plan."
Usage: #example
* active = true
* name = "Example Medical Plan"

Instance: example-dental-practice
InstanceOf: $ucOrganization
Title: "Example dental practice"
Description: "A synthetic billing provider."
Usage: #example
* active = true
* name = "Example Dental Practice"

Instance: example-oral-claim
InstanceOf: ODEOralClaim
Title: "Example: oral claim on the dental-for-medical rail"
Description: "A dental practice bills a medical plan for a dental service inextricably linked to a covered medical service. The CDT code is a placeholder: CDT is not reproduced here."
Usage: #example
* meta.profile = Canonical(ODEOralClaim)
* extension[billingRail].valueCodeableConcept = ODEBillingRailCS#dental-for-medical
* extension[inextricableLinkage].extension[coveredServiceCategory].valueCodeableConcept = ODEInextricableLinkageCategory#dialysis-esrd
* extension[inextricableLinkage].extension[linkingDiagnosis].valueCodeableConcept = $icd10#N18.6 "End stage renal disease"
* extension[inextricableLinkage].extension[attestation].valueBoolean = true
* status = #active
* type = $claimType#oral
* use = #claim
* patient = Reference(example-patient)
* created = "2027-02-10"
* insurer = Reference(example-insurer)
* provider = Reference(example-dental-practice)
* priority = http://terminology.hl7.org/CodeSystem/processpriority#normal
* referral = Reference(example-m2d-referral-dialysis)
* diagnosis[linkage].sequence = 1
* diagnosis[linkage].diagnosisCodeableConcept = $icd10#N18.6 "End stage renal disease"
* insurance.sequence = 1
* insurance.focal = true
* insurance.coverage.display = "Example Medical Plan coverage"
* item.sequence = 1
* item.productOrService.coding[cdt].system = $cdt
* item.productOrService.coding[cdt].code = #D0000
* item.productOrService.coding[hcpcs].system = $hcpcs
* item.productOrService.coding[hcpcs].code = #G0330
* item.productOrService.text = "Dental service linked to the covered medical service (the CDT code is a placeholder; the HCPCS code is illustrative)"
* item.modifier[kx] = $hcpcs#KX
* item.servicedDate = "2027-02-09"
* item.bodySite.coding[tooth] = $tooth#30

Instance: example-claim-bundle
InstanceOf: ODEClaimBundle
Title: "Example: claim Bundle for Claim/$submit"
Description: "The Bundle a submitter posts: the claim first, then what it references."
Usage: #example
* type = #collection
* timestamp = "2027-02-10T09:00:00-05:00"
* entry[claim].fullUrl = "https://oralhealthalliance.net/fhir/Claim/example-oral-claim"
* entry[claim].resource = example-oral-claim
* entry[1].fullUrl = "https://oralhealthalliance.net/fhir/Patient/example-patient"
* entry[1].resource = example-patient
* entry[2].fullUrl = "https://oralhealthalliance.net/fhir/Organization/example-insurer"
* entry[2].resource = example-insurer
* entry[3].fullUrl = "https://oralhealthalliance.net/fhir/Organization/example-dental-practice"
* entry[3].resource = example-dental-practice
* entry[4].fullUrl = "https://oralhealthalliance.net/fhir/ServiceRequest/example-m2d-referral-dialysis"
* entry[4].resource = example-m2d-referral-dialysis
