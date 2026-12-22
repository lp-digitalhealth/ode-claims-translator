#!/usr/bin/env bash
# Builds the claim input profiles and validates every example against them.
# Needs: SUSHI, Java 17+, the HL7 validator jar, and the referral guide's package in the local
# FHIR cache as hl7.fhir.us.ode#dev (the IG Publisher puts it there when it builds ode-ig).
# Usage: VALIDATOR=/path/to/validator_cli.jar scripts/build.sh
set -eu
cd "$(dirname "$0")/.."
GUIDE="$HOME/.fhir/packages/hl7.fhir.us.ode#dev"
[ -d "$GUIDE" ] || { echo "Missing $GUIDE: build ode-ig with the IG Publisher first."; exit 2; }
: "${VALIDATOR:?set VALIDATOR to the path of validator_cli.jar}"
rm -rf fsh-generated
sushi .
java -jar "$VALIDATOR" fsh-generated/resources -version 4.0.1 \
  -ig "$GUIDE/package" -ig hl7.fhir.us.core#6.1.0 -ig fsh-generated/resources -tx n/a -allow-example-urls true
