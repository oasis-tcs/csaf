## Publisher, Contact, and License{#publisher-contact-and-license}

The free text `$.document.publisher.contact_details` of CSAF 2.0 is replaced by the object `$.document.publisher.contact`
(type `$['$defs'].contact_t`) with the properties `details`, `email`, `public_openpgp_key_url`, and `url`.
The same type describes the contact of an entity in the involvement.

The publisher category `multiplier` is new, for parties that pass on information of others.

The new `$.document.license_expression` states the license of the document as an SPDX license expression [cite](#SPDX-License-Expressions).
Tests 6.1.54, 6.1.55, and 6.2.43 to 6.2.46 check license expressions and license texts.
