#!/usr/bin/env bash
# One-time download of the images and documents from the live Wix site
# into assets/ and docs/. Run from the repo root:  ./fetch-assets.sh
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p assets docs

UGD="https://1ce53e0c-b1a7-4dee-81a4-022245cb5f50.usrfiles.com/ugd"
MEDIA="https://static.wixstatic.com/media"

fetch() { echo "→ $2"; curl -fsSL "$1" -o "$2"; }

fetch "$MEDIA/f6a92a_b1fe8e69d6ed4748ac87b2a118ecdd74~mv2.jpg" assets/hero.jpg
fetch "$MEDIA/f6a92a_30113ebf6d9f43329ad64930f04a9f1b~mv2.png" assets/fcdo-logo.png
fetch "$UGD/f6a92a_b2d1783a42384877a097d720f92428b1.docx"      docs/application-questionnaire.docx
fetch "$UGD/f6a92a_d581c1f94e304860af0131ed7084c569.pdf"       docs/barrier-briefs.pdf
fetch "$UGD/f6a92a_5d437effa8d84105983c73eb501ae30a.pdf"       docs/faq.pdf
fetch "$UGD/f6a92a_55282919fea140c0b3a75689e09eaa98.pdf"       docs/privacy-notice.pdf

echo "Done. Expected sizes: hero.jpg ~137KB, fcdo-logo.png ~170KB, docx ~75KB, PDFs ~196–221KB."
ls -l assets docs
