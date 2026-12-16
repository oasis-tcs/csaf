# Safety, Security, and Data Protection{#safety-changes}

Section 8 of CSAF 2.1 keeps the considerations of CSAF 2.0:
the security considerations of JSON from RFC 8259, no HTML in messages, hardened Markdown processors,
disabled or sanitized HTML, a fallback to plain text, and no value of a CSAF document run as code.
It adds the following:

- **A general requirement.**
  All safety, security, and data protection requirements relevant to the context in which CSAF documents are used
  are translated into, and enforced through, CSAF implementations and processes.
- **Duplicate JSON keys.**
  RFC 8259 asks for unique keys but does not enforce them.
  A tool might display one value of a duplicate key and process the other, so CSAF tools should handle duplicate keys appropriately.
- **Markdown and links.**
  Messages use GitHub-flavored Markdown, where CSAF 2.0 named all variants of Markdown.
  Links are treated apart from HTML: CSAF consumers either remove all actions from links,
  or make only those links actionable that are known to be safe.
  The example of dangerous HTML is now `data:image/svg+xml`, the example of a dangerous link `javascript:`.
- **Cross-origin access.**
  Requirement 25 (section 7.1.25 of CSAF 2.1) allows the wildcard or named domains in `Access-Control-Allow-Origin`.
  Section 8 explains why named domains carry the higher risk: browsers may send credentials to them,
  the server needs more code and configuration, and the list can reveal internal structures.
  The header should only be served on files and directories with CSAF data,
  and restricted feeds should use authentication that browsers do not send when the wildcard is used.
- **Validation.**
  A CSAF validator evaluates every element a JSONPath expression selects,
  and does not stop after the first one unless a non-default option tells it to.
  JSON Pointer (RFC 6901) is recommended to refer to an element of a CSAF document.
  CSAF tools have carefully chosen default options.
  Against denial of service, a validator is recommended to limit the number of messages of a test or a run,
  and it then indicates that more messages may have been suppressed.
- **Schemas from documents.**
  CSAF producers, consumers, and validators should not retrieve the JSON schemas a document names from their URLs.
  An option to load missing schemas is never the default and comes with a warning about its risks.
  Tools should keep local copies of the schemas they need, and of the data from registries and other sources,
  and check them for updates, such as errata, at least before each release.
- **Personal data.**
  Names in acknowledgments and email addresses in involvement can be personally identifiable information.
  The issuing party ensures that it is allowed to publish them;
  consent of the acknowledged party makes this possible.
