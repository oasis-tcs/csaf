
![](https://docs.oasis-open.org/templates/OASISLogo-v3.0.png)

# CSAF Validator Interoperability Version 1.0

## Committee Note Draft 01

## 02 December 2026

#### This stage
<https://docs.oasis-open.org/csaf/csaf-validator-interop/v1.0/cnd01/csaf-validator-interop-v1.0-cnd01.md> (Authoritative) \
<https://docs.oasis-open.org/csaf/csaf-validator-interop/v1.0/cnd01/csaf-validator-interop-v1.0-cnd01.html> \
<https://docs.oasis-open.org/csaf/csaf-validator-interop/v1.0/cnd01/csaf-validator-interop-v1.0-cnd01.pdf>

#### Previous stage
N/A

#### Latest stage
<https://docs.oasis-open.org/csaf/csaf-validator-interop/v1.0/csaf-validator-interop-v1.0.md> (Authoritative) \
<https://docs.oasis-open.org/csaf/csaf-validator-interop/v1.0/csaf-validator-interop-v1.0.html> \
<https://docs.oasis-open.org/csaf/csaf-validator-interop/v1.0/csaf-validator-interop-v1.0.pdf>

#### Technical Committee
[OASIS Common Security Advisory Framework (CSAF) TC](https://www.oasis-open.org/committees/csaf/)

#### Chairs
Justin Murphy (justin.murphy@mail.cisa.dhs.gov), [DHS Cybersecurity and Infrastructure Security Agency (CISA)](https://www.cisa.gov) \
Stefan Hagen (stefan@hagen.link), [Individual](https://stefan-hagen.website/)

#### Editors
Stefan Hagen (stefan@hagen.link), [Individual](https://stefan-hagen.website/) \
Given Family (email-address), [Affiliation](https://affiliation.example/)

#### Additional artifacts
This prose document is one component of a Work Product that also includes:

- Validation Service OpenAPI description: <https://docs.oasis-open.org/csaf/csaf-validator-interop/v1.0/cnd01/schema/validation-service.openapi.yaml>. \
Latest stage: <https://docs.oasis-open.org/csaf/csaf-validator-interop/v1.0/schema/validation-service.openapi.yaml>.

#### Related work
This document is related to:

- _Common Security Advisory Framework Version 2.0_. Edited by Langley Rock, Stefan Hagen, and Thomas Schmidt. 18 November 2022. OASIS Standard. <https://docs.oasis-open.org/csaf/csaf/v2.0/os/csaf-v2.0-os.html>. Latest stage: <https://docs.oasis-open.org/csaf/csaf/v2.0/csaf-v2.0.html>.
- _Common Security Advisory Framework Version 2.1_. Edited by Stefan Hagen and Thomas Schmidt. 09 November 2026. OASIS Committee Specification 01. <https://docs.oasis-open.org/csaf/csaf/v2.1/cs01/csaf-v2.1-cs01.html>. Latest stage: <https://docs.oasis-open.org/csaf/csaf/v2.1/csaf-v2.1.html>.
- _Static Analysis Results Interchange Format (SARIF) Version 2.1.0 Plus Errata 01_. Edited by Michael C. Fanning and Laurence J. Golding. 28 August 2023. OASIS Standard incorporating Approved Errata. <https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/sarif-v2.1.0-errata01-os-complete.html>. Latest stage: <https://docs.oasis-open.org/sarif/sarif/v2.1.0/sarif-v2.1.0.html>.

#### Abstract
CSAF validators are offered as command line tools, as libraries, and as web services.
This Committee Note gives guidance on common command line options, on a common format for validation results,
and on a common web service interface, so that tools from different vendors can be exchanged and combined.

#### Status
This is a Non-Standards Track Work Product. The patent provisions of the OASIS IPR Policy do not apply.

This document was last revised or approved by the OASIS Common Security Advisory Framework (CSAF) TC on the above date. The level of approval is also listed above. Check the "Latest stage" location noted above for possible later revisions of this document. Any other numbered Versions and other technical work produced by the Technical Committee (TC) are listed at <https://www.oasis-open.org/committees/tc_home.php?wg_abbrev=csaf#technical>.

TC members should send comments on this document to the TC's email list. Others should send comments to the TC's public comment list, after subscribing to it by following the instructions at the "Send A Comment" button on the TC's web page at <https://www.oasis-open.org/committees/csaf/>.

#### Citation format
When referencing this document the following citation format should be used:

**[CSAF-Validator-Interop-v1.0]**

_CSAF Validator Interoperability Version 1.0_. Edited by Stefan Hagen and Given Family. 02 December 2026. OASIS Committee Note Draft 01. <https://docs.oasis-open.org/csaf/csaf-validator-interop/v1.0/cnd01/csaf-validator-interop-v1.0-cnd01.html>. Latest stage: <https://docs.oasis-open.org/csaf/csaf-validator-interop/v1.0/csaf-validator-interop-v1.0.html>.

---

## Notices

Copyright © OASIS Open 2026. All Rights Reserved.

All capitalized terms in the following text have the meanings assigned to them in the OASIS Intellectual Property Rights Policy (the "OASIS IPR Policy"). The full [Policy](https://www.oasis-open.org/policies-guidelines/ipr/) may be found at the OASIS website.

This document and translations of it may be copied and furnished to others, and derivative works that comment on or otherwise explain it or assist in its implementation may be prepared, copied, published, and distributed, in whole or in part, without restriction of any kind, provided that the above copyright notice and this section are included on all such copies and derivative works. However, this document itself may not be modified in any way, including by removing the copyright notice or references to OASIS, except as needed for the purpose of developing any document or deliverable produced by an OASIS Technical Committee (in which case the rules applicable to copyrights, as set forth in the OASIS IPR Policy, must be followed) or as required to translate it into languages other than English.

The limited permissions granted above are perpetual and will not be revoked by OASIS or its successors or assigns.

This document and the information contained herein is provided on an "AS IS" basis and OASIS DISCLAIMS ALL WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO ANY WARRANTY THAT THE USE OF THE INFORMATION HEREIN WILL NOT INFRINGE ANY OWNERSHIP RIGHTS OR ANY IMPLIED WARRANTIES OF MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE.

The name "OASIS" is a trademark of [OASIS](https://www.oasis-open.org/), the owner and developer of this document, and should be used only to refer to the organization and its official outputs. OASIS welcomes reference to, and implementation and use of, documents, while reserving the right to enforce its marks against misleading uses. Please see <https://www.oasis-open.org/policies-guidelines/trademark/> for above guidance.
