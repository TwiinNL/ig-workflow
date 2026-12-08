// Task.owner of the Coordination Task and the Cancellation Request Task: a HealthcareService
// conforming to NL-GF-HealthcareService (nl.generiekefuncties.fhir 26.2.0), identified by the
// identifier from its AssignedId slice.
RuleSet: OwnerHealthcareService
* owner 1..1
* owner only Reference($nl-gf-healthcareservice)
* owner ^comment = "The reference identifies a HealthcareService conforming to NL-GF-HealthcareService (Generic Functions for data exchange – Implementation Guide, version 26.2.0, package nl.generiekefuncties.fhir), by the identifier from its AssignedId slice. See https://fhir.generiekefuncties.nl/26.2.0/index.html"
* owner.type 1..1
* owner.type = "HealthcareService"
* owner.identifier 1..1
* owner.identifier.system 1..1
* owner.identifier.value 1..1
* owner.identifier obeys twiin-aid-1
* owner.identifier.assigner 1..1
* owner.identifier.assigner.identifier 1..1
* owner.identifier.assigner.identifier.system 1..1
* owner.identifier.assigner.identifier.value 1..1

Invariant: twiin-aid-1
Description: "The assigner of the identifier is not identified by a KvK number (TA section Search parameters)."
Expression: "assigner.identifier.where(system = 'http://kvk.nl').empty()"
Severity: #error

Invariant: twiin-task-1
Description: "When statusReason is populated, statusReason.text SHOULD be populated (TA section Summary of the profiles)."
Expression: "statusReason.exists() implies statusReason.text.exists()"
Severity: #warning
