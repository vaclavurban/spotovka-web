#!/bin/sh
# Copies the legal texts from the app repo (Spotovka/Legal/*.md) so the web and the app say the same thing.
set -e
S="${1:-../Spotovka/Spotovka/Legal}"
cd "$(dirname "$0")"
fm(){ printf -- '---\nlayout: default\nlang: %s\ntitle: "%s"\n---\n\n' "$1" "$2"; }
{ fm cs "Zásady ochrany osobních údajů"; cat "$S/privacy-cs.md"; } > privacy.md
{ fm cs "Podmínky použití"; cat "$S/terms-cs.md"; } > terms.md
{ fm sk "Zásady ochrany osobných údajov"; cat "$S/privacy-sk.md"; } > sk/privacy.md
{ fm sk "Podmienky používania"; cat "$S/terms-sk.md"; } > sk/terms.md
{ fm en "Privacy Policy"; cat "$S/privacy-en.md"; } > en/privacy.md
{ fm en "Terms of Use"; cat "$S/terms-en.md"; } > en/terms.md
echo "Synced from $S"
