Instance: ode-claim-submit
InstanceOf: OperationDefinition
Title: "ODE Claim Submit"
Usage: #definition
* name = "ODEClaimSubmit"
* status = #draft
* kind = #operation
* experimental = false
* date = "2026-12-21"
* description = "Submit a claim for adjudication. Modeled on the Da Vinci PAS Claim/$submit operation: the input is one ODE Claim Bundle; the output is a Bundle whose first entry is the ClaimResponse, or an OperationOutcome when the Bundle cannot be processed. An input to the OHIA claims translator; the X12 837 transaction is the master record of a claim."
* code = #submit
* system = false
* type = true
* instance = false
* resource = #Claim
* parameter[0].name = #resource
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].documentation = "An ODE Claim Bundle: the claim and every resource it references."
* parameter[=].type = #Bundle
* parameter[=].targetProfile = Canonical(ODEClaimBundle)
* parameter[+].name = #return
* parameter[=].use = #out
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].documentation = "A Bundle whose first entry is the ClaimResponse."
* parameter[=].type = #Bundle

Instance: ode-claim-submitter
InstanceOf: CapabilityStatement
Title: "ODE Claim Submitter"
Usage: #definition
* name = "ODEClaimSubmitter"
* status = #draft
* experimental = false
* date = "2026-12-21"
* description = "Requirements for a system that submits ODE claims. An input to the OHIA claims translator; the X12 837 transaction is the master record of a claim."
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest.mode = #client
* rest.documentation = "A submitter posts one ODE Claim Bundle to Claim/$submit. Every claim SHALL populate meta.profile with the ODE claim profile it conforms to."
* rest.resource[0].type = #Claim
* rest.resource[=].supportedProfile[0] = Canonical(ODEOralClaim)
* rest.resource[=].supportedProfile[+] = Canonical(ODEProfessionalClaim)
* rest.resource[=].supportedProfile[+] = Canonical(ODEInstitutionalClaim)
* rest.resource[=].operation[0].name = "submit"
* rest.resource[=].operation[=].definition = Canonical(ode-claim-submit)

Instance: ode-claim-receiver
InstanceOf: CapabilityStatement
Title: "ODE Claim Receiver"
Usage: #definition
* name = "ODEClaimReceiver"
* status = #draft
* experimental = false
* date = "2026-12-21"
* description = "Requirements for a system that receives ODE claims and routes them by billing rail. An input to the OHIA claims translator; the X12 837 transaction is the master record of a claim."
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest.mode = #server
* rest.documentation = "A receiver accepts Claim/$submit, routes the claim by its billing rail and claim type, and SHALL NOT reject a Bundle because it carries resources that are not profiled."
* rest.resource[0].type = #Claim
* rest.resource[=].supportedProfile[0] = Canonical(ODEOralClaim)
* rest.resource[=].supportedProfile[+] = Canonical(ODEProfessionalClaim)
* rest.resource[=].supportedProfile[+] = Canonical(ODEInstitutionalClaim)
* rest.resource[=].operation[0].name = "submit"
* rest.resource[=].operation[=].definition = Canonical(ode-claim-submit)
