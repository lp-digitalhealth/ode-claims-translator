ValueSet: ODEClaimCareTeamRoleVS
Id: ode-claim-care-team-role
Title: "ODE Claim Care Team Role Value Set"
Description: "Roles of care team members on an ODE claim: the HL7 claim care team roles."
* ^url = "http://ohia-codes.org/ValueSet/ode-claim-care-team-role"
* ^experimental = false
* include codes from system $careTeamRole

ValueSet: ODEClaimSupportingInfoCategoryVS
Id: ode-claim-supporting-info-category
Title: "ODE Claim Supporting Information Category Value Set"
Description: "Categories of supporting information on an ODE claim: the HL7 claim information categories."
* ^url = "http://ohia-codes.org/ValueSet/ode-claim-supporting-info-category"
* ^experimental = false
* include codes from system $claimInfoCategory

ValueSet: ODEClaimDiagnosisTypeVS
Id: ode-claim-diagnosis-type
Title: "ODE Claim Diagnosis Type Value Set"
Description: "Types of diagnosis on an ODE claim: the HL7 example diagnosis types."
* ^url = "http://ohia-codes.org/ValueSet/ode-claim-diagnosis-type"
* ^experimental = false
* include codes from system $diagnosisType
