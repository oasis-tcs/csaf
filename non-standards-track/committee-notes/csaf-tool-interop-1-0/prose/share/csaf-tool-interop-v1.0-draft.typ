
// Passthrough conf: this template owns all layout; pandoc keyword args are accepted
// but ignored — the positional arg (doc body) is what we use.
#let conf(..args) = args.pos().first()


// ── Shared OASIS brand (typography, code, headings, tables, …) ────────────────

#import "../etc/oasis.typ": oasis-setup

// ── Page layout (per committee note) ──────────────────────────────────────────

#set page(
  paper: "a4",
  margin: (top: 2cm, bottom: 2cm, left: 1cm, right: 1cm),
  header: align(center, text(size: 10pt)[Non-Standards Track Work Product]),
  footer: context grid(
    inset: (top: 0.4em),
    stroke: (top: 0.5pt),
    columns: (1fr, 2fr, 1fr),
    align: (left + horizon, center + horizon, right + horizon),
    text(size: 8pt)[csaf-tool-interop-v1.0-cnd01],
    text(size: 8pt)[Copyright © OASIS Open 2026. All Rights Reserved.],
    text(size: 8pt)[02 December 2026 — Page #counter(page).display()
      of #counter(page).final().first()],
  ),
)

// Language (font and base size come from oasis-setup)
#set text(lang: "en")

// ── Apply OASIS brand + pandoc passthrough ────────────────────────────────────

#show: oasis-setup
#show: doc => conf(
  sectionnumbering: none,
  pagenumbering: none,
  cols: 1,
  doc,
)

#set heading(numbering: (..nums) => {
  let n = nums.pos()
  let base = numbering("1.1", ..n)
  if n.len() == 1 { base + "." } else { base }
})
#show raw: set text(size: 0.85em)
#box(image("images/OASISLogo-v3.0.png"))

#heading(level: 1, outlined: false, numbering: none)[CSAF Tool
Interoperability Version 1.0]
<csaf-tool-interoperability-version-1-0>
#heading(level: 2, outlined: false, numbering: none)[Committee Note
Draft 01]
<committee-note-draft-01>
#heading(level: 2, outlined: false, numbering: none)[02 December 2026]
<02-december-2026>
#heading(level: 4, outlined: false, numbering: none)[This stage]
<this-stage>
#link("https://docs.oasis-open.org/csaf/csaf-tool-interop/v1.0/cnd01/csaf-tool-interop-v1.0-cnd01.md")
(Authoritative) \
#link("https://docs.oasis-open.org/csaf/csaf-tool-interop/v1.0/cnd01/csaf-tool-interop-v1.0-cnd01.html")
\
#link("https://docs.oasis-open.org/csaf/csaf-tool-interop/v1.0/cnd01/csaf-tool-interop-v1.0-cnd01.pdf")

#heading(level: 4, outlined: false, numbering: none)[Previous stage]
<previous-stage>
N/A

#heading(level: 4, outlined: false, numbering: none)[Latest stage]
<latest-stage>
#link("https://docs.oasis-open.org/csaf/csaf-tool-interop/v1.0/csaf-tool-interop-v1.0.md")
(Authoritative) \
#link("https://docs.oasis-open.org/csaf/csaf-tool-interop/v1.0/csaf-tool-interop-v1.0.html")
\
#link("https://docs.oasis-open.org/csaf/csaf-tool-interop/v1.0/csaf-tool-interop-v1.0.pdf")

#heading(level: 4, outlined: false, numbering: none)[Technical
Committee]
<technical-committee>
#link("https://www.oasis-open.org/committees/csaf/")[OASIS Common Security Advisory Framework (CSAF) TC]

#heading(level: 4, outlined: false, numbering: none)[Chairs]
<chairs>
Justin Murphy (justin.murphy\@mail.cisa.dhs.gov),
#link("https://www.cisa.gov")[DHS Cybersecurity and Infrastructure Security Agency (CISA)]
\ Stefan Hagen (stefan\@hagen.link),
#link("https://stefan-hagen.website/")[Individual]

#heading(level: 4, outlined: false, numbering: none)[Editors]
<editors>
Stefan Hagen (stefan\@hagen.link),
#link("https://stefan-hagen.website/")[Individual] \ Given Family
(email-address), #link("https://affiliation.example/")[Affiliation]

#heading(level: 4, outlined: false, numbering: none)[Additional
artifacts]
<additional-artifacts>
This prose document is one component of a Work Product that also
includes:

- Validation Service OpenAPI description:
  #link("https://docs.oasis-open.org/csaf/csaf-tool-interop/v1.0/cnd01/schema/validation-service.openapi.yaml").
  \ Latest stage:
  #link("https://docs.oasis-open.org/csaf/csaf-tool-interop/v1.0/schema/validation-service.openapi.yaml").

#heading(level: 4, outlined: false, numbering: none)[Related work]
<related-work>
This document is related to:

- #emph[Common Security Advisory Framework Version 2.0]. Edited by
  Langley Rock, Stefan Hagen, and Thomas Schmidt. 18 November 2022.
  OASIS Standard.
  #link("https://docs.oasis-open.org/csaf/csaf/v2.0/os/csaf-v2.0-os.html").
  Latest stage:
  #link("https://docs.oasis-open.org/csaf/csaf/v2.0/csaf-v2.0.html").
- #emph[Common Security Advisory Framework Version 2.1]. Edited by
  Stefan Hagen and Thomas Schmidt. 09 November 2026. OASIS Committee
  Specification 01.
  #link("https://docs.oasis-open.org/csaf/csaf/v2.1/cs01/csaf-v2.1-cs01.html").
  Latest stage:
  #link("https://docs.oasis-open.org/csaf/csaf/v2.1/csaf-v2.1.html").
- #emph[Static Analysis Results Interchange Format (SARIF) Version 2.1.0
  Plus Errata 01]. Edited by Michael C. Fanning and Laurence J. Golding.
  28 August 2023. OASIS Standard incorporating Approved Errata.
  #link("https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/sarif-v2.1.0-errata01-os-complete.html").
  Latest stage:
  #link("https://docs.oasis-open.org/sarif/sarif/v2.1.0/sarif-v2.1.0.html").

#heading(level: 4, outlined: false, numbering: none)[Abstract]
<abstract>
CSAF validators are offered as command line tools, as libraries, and as
web services. This Committee Note gives guidance on common command line
options, on a common format for validation results, and on a common web
service interface, so that tools from different vendors can be exchanged
and combined.

#heading(level: 4, outlined: false, numbering: none)[Status]
<status>
This is a Non-Standards Track Work Product. The patent provisions of the
OASIS IPR Policy do not apply.

This document was last revised or approved by the OASIS Common Security
Advisory Framework (CSAF) TC on the above date. The level of approval is
also listed above. Check the "Latest stage" location noted above for
possible later revisions of this document. Any other numbered Versions
and other technical work produced by the Technical Committee (TC) are
listed at
#link("https://www.oasis-open.org/committees/tc_home.php?wg_abbrev=csaf#technical").

TC members should send comments on this document to the TC's email list.
Others should send comments to the TC's public comment list, after
subscribing to it by following the instructions at the "Send A Comment"
button on the TC's web page at
#link("https://www.oasis-open.org/committees/csaf/").

#heading(level: 4, outlined: false, numbering: none)[Citation format]
<citation-format>
When referencing this document the following citation format should be
used:

#strong[\[CSAF-Tool-Interop-v1.0\]]

#emph[CSAF Tool Interoperability Version 1.0]. Edited by Stefan Hagen
and Given Family. 02 December 2026. OASIS Committee Note Draft 01.
#link("https://docs.oasis-open.org/csaf/csaf-tool-interop/v1.0/cnd01/csaf-tool-interop-v1.0-cnd01.html").
Latest stage:
#link("https://docs.oasis-open.org/csaf/csaf-tool-interop/v1.0/csaf-tool-interop-v1.0.html").

#heading(level: 2, outlined: false, numbering: none)[Notices]
<notices>
Copyright © OASIS Open 2026. All Rights Reserved.

All capitalized terms in the following text have the meanings assigned
to them in the OASIS Intellectual Property Rights Policy (the "OASIS IPR
Policy"). The full
#link("https://www.oasis-open.org/policies-guidelines/ipr/")[Policy] may
be found at the OASIS website.

This document and translations of it may be copied and furnished to
others, and derivative works that comment on or otherwise explain it or
assist in its implementation may be prepared, copied, published, and
distributed, in whole or in part, without restriction of any kind,
provided that the above copyright notice and this section are included
on all such copies and derivative works. However, this document itself
may not be modified in any way, including by removing the copyright
notice or references to OASIS, except as needed for the purpose of
developing any document or deliverable produced by an OASIS Technical
Committee (in which case the rules applicable to copyrights, as set
forth in the OASIS IPR Policy, must be followed) or as required to
translate it into languages other than English.

The limited permissions granted above are perpetual and will not be
revoked by OASIS or its successors or assigns.

This document and the information contained herein is provided on an "AS
IS" basis and OASIS DISCLAIMS ALL WARRANTIES, EXPRESS OR IMPLIED,
INCLUDING BUT NOT LIMITED TO ANY WARRANTY THAT THE USE OF THE
INFORMATION HEREIN WILL NOT INFRINGE ANY OWNERSHIP RIGHTS OR ANY IMPLIED
WARRANTIES OF MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE.

The name "OASIS" is a trademark of
#link("https://www.oasis-open.org/")[OASIS], the owner and developer of
this document, and should be used only to refer to the organization and
its official outputs. OASIS welcomes reference to, and implementation
and use of, documents, while reserving the right to enforce its marks
against misleading uses. Please see
#link("https://www.oasis-open.org/policies-guidelines/trademark/") for
above guidance.

#pagebreak(weak: true)
// set channels.typst.toc-dots: true in nide.yaml to add dot leaders
#show outline.entry: set outline.entry(fill: none)
#outline(title: "Table of Contents", depth: 2)
#pagebreak(weak: true)
= Introduction
<introduction>
\(This Committee Note is non-normative. Where it uses words like
"should", they express a recommendation of the CSAF TC, not a
requirement of a specification.)

== Background
<background>
As the CSAF ecosystem grows, more and more tools validate CSAF
documents: command line tools, libraries in several programming
languages, and web services. Each of them came with its own options, its
own result format, and its own service interface. Users who switch
tools, or who combine them in pipelines, pay for every such difference.

== Purpose
<purpose>
This Committee Note describes a common interface for CSAF validators in
three parts: command line options and arguments (section
#link(<command-line-interface>)[2]), the format of validation results
(section #link(<validation-result>)[3]), and the interface of validation
web services (section #link(<web-service-interface>)[4]).

It builds on the CSAF validator conformance targets of
\[#link(<CSAF-v2.0>)[CSAF-v2.0]\] and \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]
and does not change them.

== Terminology
<terminology>
This Committee Note uses the terms of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\],
in particular test, test preset, and CSAF validator. The following
additional terms are used in this document:

/ Validation result: The outcome of running a set of tests on one CSAF
    document.
/ Validation service: A CSAF validator offered as a web service.

#quote(block: true)[
Editor's note: to be completed as the sections below are drafted.
]

#pagebreak(weak: true)
= Command Line Interface
<command-line-interface>
This section recommends names for the options of command line tools that
implement CSAF conformance targets, and how such tools take their
arguments and report their outcome. As the CSAF ecosystem grows, users
combine tools of different vendors in scripts and pipelines; common
names let them switch tools without rewriting those scripts.

The recommendations follow the GNU Coding Standards for command line
interfaces \[#link(<GNU-CS>)[GNU-CS]\]: long options start with two
dashes, short options with one dash and a single letter.

A tool may implement one conformance target, or several as subcommands
(for example `csaf-tool validate` and `csaf-tool convert`). The
recommendations apply to each tool and to each subcommand alike.

== Options
<options>
A tool should use the following names if it implements the associated
functionality on the command line:

#figure(
  align(center)[#table(
    columns: (10.67%, 12%, 9.33%, 8%, 60%),
    align: (left,left,left,left,left,),
    table.header([Meaning], [Long option], [Short
      option], [Repeatable], [Comment],),
    table.hline(),
    [Help], [`--help`], [`-h`], [no], [Prints how to use the tool, then
    exits],
    [Version], [`--version`], [`-V`], [no], [Prints the version of the
    tool, then exits],
    [Verbose], [`--verbose`], [`-v`], [no], [More output; an alternative
    to a log level option],
    [Quiet], [`--quiet`], [`-q`], [no], [Less output: only failures and
    the summary],
    [Configuration], [`--config`], [`-c`], [no], [The configuration file
    to use],
    [Output file], [`--output`], [`-o`], [no], [Where to write the
    result, instead of the standard output],
    [Output format], [`--format`], [`-f`], [no], [The format of the
    result (section #link(<output-formats>)[2.1.3])],
    [CSAF version], [`--csaf-version`], [`-C`], [no], [`auto` or a CSAF
    version such as `2.0` or `2.1` (section
    #link(<csaf-version-selection>)[4.4])],
    [Test selection], [`--test`], [`-t`], [yes], [A test or a preset to
    run (section #link(<test-selection>)[2.1.1])],
    [Test exclusion], [`--exclude-test`], [], [yes], [A test not to run,
    even if a selected preset includes it],
    [Elevation], [`--elevate`], [], [yes], [An option of test result
    elevation, optionally limited to some tests],
    [Validator], [`--validator`], [], [no], [The base URL of a
    validation service (section #link(<web-service-interface>)[4])],
    [Language], [`--language`], [`-l`], [no], [The target language of a
    CSAF translator],
    [User agent], [`--user-agent`], [], [no], [The HTTP user agent of a
    CSAF downloader],
  )]
  , kind: table
  )

The short option `-V` is kept for the version, as most tools use it that
way; the validator has no short option. Options that a tool does not
implement are not reserved: a tool may give their short names to other
functions, but should not give the long names a different meaning.

=== Test Selection
<test-selection>
The option `--test` takes the identifier of a test (section
#link(<test-and-preset-identifiers>)[3.3]) or the name of a preset; one
option for both lets presets and tests combine naturally:

```sh
csaf-validator -t basic -t 6.2.1 advisory.json
```

This runs the tests of the preset `basic` and the recommended test
6.2.1, which `basic` does not contain. The tests to run are the union of
the tests of all selected presets and all selected tests, without the
excluded tests. As in section 6.4 of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\],
presets combine with `+` as their union, so `-t basic+recommended`
selects the same tests as `-t extended`. Without `--test`, a validator
runs the preset `basic`.

A test or preset that the tool does not implement should never pass
unnoticed: the tool either runs the tests it can and reports the missing
ones as a warning, or refuses to run and exits with the status `2`
(section #link(<tests-and-presets-the-validator-lacks>)[3.2.5]). A
typing error in a test name thus shows, rather than silently leading to
a smaller set of tests.

=== Test Result Elevation
<command-line--test-result-elevation>
The option `--elevate` takes one of the options of test result elevation
(section 6.5 of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]): `all-as-error`,
`as-level-up`, `info-as-error`, `info-as-warning`, or
`warning-as-error`. Without further parameters, it applies to all
executed tests. An equals sign and a comma-separated list of tests or
presets limit it to those:

```sh
csaf-validator -t extended --elevate warning-as-error=6.2.1,6.2.5 advisory.json
```

=== Output Formats
<output-formats>
The value `sarif` of `--format` selects the validation result of section
#link(<validation-result>)[3]. The value `text` (the default) selects a
form for people to read, whose layout is up to the tool. Other values
are up to the tool.

=== Abbreviations and Self-Description
<abbreviations-and-self-description>
Like `getopt_long`, a tool may accept an unambiguous prefix of a long
option (for example `--form` for `--format`). Scripts should spell
options out in full, as a later version of a tool may add an option that
makes a prefix ambiguous.

A tool may describe its own interface in a machine-readable form (for
example with an option `--interface json`), so that wrappers,
documentation generators, and agents can learn the options without
parsing the help text.

#quote(block: true)[
Editor's note: open for the TC: a named input option (`--input`, `-i`)
to pair with `--output`, or arguments only (section
#link(<arguments>)[2.2]); `-t` (as used here) or `-T` for the test
selection; whether the self-description should have a common name and
format.
]

== Arguments
<arguments>
What follows the options are the arguments: the files, URLs, or domains
that the tool operates on. A tool that takes CSAF documents takes them
as arguments, so that shells expand patterns and scripts pass lists:

```sh
csaf-validator -f sarif -o results.sarif advisories/*.json
```

A single dash (`-`) as an argument stands for the standard input, and
two dashes (`--`) end the options, so that an argument may start with a
dash.

A validator that validates several documents in one invocation reports
one run per document in one SARIF log (section
#link(<sarif-as-result-format>)[3.1]).

=== Exit Status
<exit-status>
The exit status tells scripts the outcome without parsing any output:

#figure(
  align(center)[#table(
    columns: (10%, 90%),
    align: (left,left,),
    table.header([Exit status], [Meaning],),
    table.hline(),
    [`0`], [The tool succeeded; for a validator, no document is invalid:
    each is valid or undetermined],
    [`1`], [The tool succeeded, and a validator found at least one
    invalid document (section
    #link(<overall-validation-status>)[3.2.6])],
    [`2`], [The tool could not do its work: an unknown option, a test it
    refuses, a missing file, or an internal error],
  )]
  , kind: table
  )

This follows tools such as `diff` and `grep`, which use `1` for a
negative answer and `2` for trouble. An undetermined document, for
example after a run of only the preset `recommended`, gives `0`: the
exit status answers whether a document was found invalid; the validation
result tells valid from undetermined.

== Single-Purpose Tools
<single-purpose-tools>
Several conformance targets of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\] may
come as tools of their own. The following table lists the configuration
each of them needs and the option that carries it:

#figure(
  align(center)[#table(
    columns: (46.67%, 26.67%, 26.67%),
    align: (left,left,left,),
    table.header([Conformance target], [Configuration], [Option],),
    table.hline(),
    [CSAF 2.0 to CSAF 2.1 Converter], [input], [argument],
    [CSAF 2.0 to CSAF 2.1 Converter], [output], [`--output`, `-o`],
    [CVRF CSAF Converter], [input], [argument],
    [CVRF CSAF Converter], [output], [`--output`, `-o`],
    [CVRF CSAF Converter], [CSAF version], [`--csaf-version`, `-C`],
    [CSAF Modifier], [modified key and value], [to be decided],
    [CSAF Translator], [language], [`--language`, `-l`],
    [CSAF Basic, Extended, and Full Validator], [tests and
    presets], [`--test`, `-t`],
    [CSAF Downloader], [HTTP user agent], [`--user-agent`],
  )]
  , kind: table
  )

A tool that implements several of these targets as subcommands uses the
same options in each subcommand.

#quote(block: true)[
Editor's note: open for the TC: the options of a CSAF Modifier (for
example a repeatable option for keys and values), and whether the TC
recommends subcommand names for tools that implement several conformance
targets.
]

#pagebreak(weak: true)
= Validation Result
<validation-result>
This section recommends a common format for the results of a CSAF
validator. The same format serves command line tools (as their
machine-readable output), libraries (as the serialization of their
result objects), and validation services (as the body of the response to
a validation request).

== SARIF as Result Format
<sarif-as-result-format>
A CSAF validator should be able to give its validation result as a SARIF
log \[#link(<SARIF-v2.1.0>)[SARIF-v2.1.0]\], with the media type
`application/sarif+json` where a media type is needed.

A validation is an analysis: a tool runs a set of rules (the tests) on
an artifact (the CSAF document) and reports what it found. SARIF is the
OASIS Standard for exchanging the results of such analyses, and reusing
it has several benefits:

- Editors, code hosting platforms, and result management systems already
  display SARIF logs, so a CSAF author sees the findings of any
  validator in the tools already in use.
- SARIF lists findings flat, each with its own severity: producers
  append findings as they arise, and consumers filter and group them as
  their use case needs.
- SARIF already has the concepts a validation result needs beyond the
  findings: the rules that were run, results of tests that passed or did
  not apply, configuration changes such as test result elevation, and
  problems of the tool itself.
- The CSAF TC does not have to define, version, and maintain a result
  format of its own.

A SARIF log holds runs, and a run is one execution of one tool. A
validation of one CSAF document should give one run, so that the
configuration of the validation and the overall result (section
#link(<overall-validation-status>)[3.2.6]) belong to exactly one
document. A validator that validates several documents in one invocation
gives one run per document in the same log.

#quote(block: true)[
Editor's note: this draft uses SARIF Version 2.1.0 Plus Errata 01, the
current OASIS Standard. The TC may move to SARIF Version 2.2 once it is
approved; the mapping below uses no property that SARIF 2.2 removes.
]

== Mapping of Test Results
<mapping-of-test-results>
The following table maps the concepts of a CSAF validation to SARIF
objects and properties. All SARIF section numbers refer to
\[#link(<SARIF-v2.1.0>)[SARIF-v2.1.0]\].

#figure(
  align(center)[#table(
    columns: (36.82%, 63.18%),
    align: (left,left,),
    table.header([CSAF validation], [SARIF],),
    table.hline(),
    [the CSAF validator], [`run.tool.driver` with `name`, `version`, and
    `informationUri` (3.19)],
    [the CSAF version the document was validated
    against], [`run.properties.csafVersion` (3.8), for example `"2.1"`],
    [a selected test the validator implements], [an element of
    `run.tool.driver.rules` (3.49): `id`, `name`, `shortDescription`,
    `defaultConfiguration.level`, also when the test did not run],
    [the validated CSAF document], [an element of `run.artifacts` (3.24)
    with its `location` and, where known, its `hashes`],
    [a finding of a failed test], [a `result` (3.27) with `kind` `fail`,
    the `level` of the test, `ruleId`, `message`, and `locations`],
    [a test that passed], [a `result` with `kind` `pass` and `level`
    `none`],
    [a test that does not apply to the document], [a `result` with
    `kind` `notApplicable` and `level` `none`],
    [a test that could not reach a decision], [a `result` with `kind`
    `open` and `level` `none`],
    [a selected test that failed inside the validator], [a `result` with
    `kind` `open`, and a notification in
    `invocation.toolExecutionNotifications` (3.20.21) whose
    `associatedRule` (3.58.3) names the test],
    [a selected test the validator skipped, for example after it stopped
    at the first error], [no `result`],
    [test result elevation], [`invocation.ruleConfigurationOverrides`
    (3.20.5), and the elevated `level` on each result],
    [a requested test or preset the validator lacks], [a notification in
    `invocation.toolConfigurationNotifications` (3.20.22); for a test,
    its `associatedRule` holds the `id` alone (3.52.1)],
    [a failure of the validator itself], [a notification in
    `invocation.toolExecutionNotifications` (3.20.21)],
  )]
  , kind: table
  )

=== Levels
<levels>
CSAF 2.1 says how a program handles a test failure: as an error for a
mandatory test, as a warning for a recommended test, and as information
for an informative test (sections 6.1, 6.2, and 6.3 of
\[#link(<CSAF-v2.1>)[CSAF-v2.1]\]). These map to the SARIF `level`
values (3.27.10) as follows:

#figure(
  align(center)[#table(
    columns: (30.12%, 18.07%, 51.81%),
    align: (left,left,left,),
    table.header([Test failure handled as], [SARIF `level`], [Set as
      `defaultConfiguration.level` of],),
    table.hline(),
    [error], [`error`], [mandatory tests and the JSON schema check],
    [warning], [`warning`], [recommended tests],
    [information], [`note`], [informative tests],
  )]
  , kind: table
  )

SARIF allows a `level` other than `none` only on results whose `kind` is
`fail` (3.27.9, 3.27.10). Results of passed, not applicable, and
undecided tests therefore have the `level` `none`.

=== Locations
<locations>
A finding points into the CSAF document by a JSON Pointer
\[#link(<RFC6901>)[RFC6901]\], which CSAF validators already give as the
instance path of a finding. The JSON Pointer is the `fullyQualifiedName`
of a logical location (3.33), as SARIF itself shows for JSON documents
in the examples of 3.33.7. The `kind` of that logical location is one of
the values SARIF suggests for JSON documents: `object`, `array`,
`property`, or `value`. A physical location (3.29) names the document
through its `artifactLocation`. Line and column regions are optional:
the same document can be serialized in many ways, while the JSON Pointer
stays the same.

=== Results without Findings
<results-without-findings>
A validator should report a result for each test it ran, also when the
test found nothing: a consumer can then tell a test that passed from a
test that was not run. The `message` of such a result, which SARIF
requires (3.27.11), names the test and its outcome.

A test that does not apply to a document, for example a test of a
profile the document does not follow, gives a result with `kind`
`notApplicable` (3.27.9). A test that could not reach a decision, for
example because a resource it needs could not be retrieved, or because
the data it tests could not be read due to another failure, gives a
result with `kind` `open`.

=== Test Result Elevation
<test-result-elevation>
Test result elevation (section 6.5 of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\])
changes the level at which test failures are reported. In SARIF this is
a configuration override: for each elevated test,
`invocation.ruleConfigurationOverrides` holds a `configurationOverride`
(3.51) whose `descriptor` names the test and whose `configuration.level`
is the elevated level. Each result of an elevated test carries the
elevated `level`.

=== Tests and Presets the Validator Lacks
<tests-and-presets-the-validator-lacks>
A request may name a test or a preset that the validator does not
implement. This should never pass unnoticed: a smaller set of tests than
requested can make an invalid document look valid. A validator reacts in
one of two ways:

- It reports the missing test or preset and runs the tests it can. The
  report is a notification in
  `invocation.toolConfigurationNotifications` with the `level`
  `warning`\; SARIF gives this very case as an example (3.20.22, example
  1). For a test, the `associatedRule` of the notification holds the
  `id` of the test alone, the form SARIF gives a reference to a rule
  without a descriptor (3.52.1); the test is not an element of
  `run.tool.driver.rules`. This also serves CSAF 2.1, which asks a CSAF
  Basic Validator to issue a warning if a "not implemented warning"
  occurs, as the validation status might not be correct (section 9.1.14
  of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]).
- It refuses the request before validating: a command line tool exits
  with the status `2` (section #link(<exit-status>)[2.2.1]), and a
  validation service answers with the status `400` (section
  #link(<responses>)[4.5]).

Reporting keeps a request portable across validators that implement
different sets of tests; refusing catches a typing error in a test name
before any result exists.

Problems of the validator itself, such as an internal error in a test,
are notifications in `invocation.toolExecutionNotifications`. A
notification with the `level` `error` in either list means that the run
failed (3.20.21, 3.20.22).

=== Overall Validation Status
<overall-validation-status>
CSAF validators determine the overall validation status after the test
result elevation (section 6.5 of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]). A
valid CSAF document passes the check against the JSON schema and does
not fail any mandatory test (section 9.1.1 of
\[#link(<CSAF-v2.1>)[CSAF-v2.1]\]): it passes the tests of the preset
`basic` (section 6.4 of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]). "Valid"
keeps this meaning here. A run that executed only some of these tests
cannot show a document valid, even when every test it executed passed.

The tests that can make a document invalid are the selected tests whose
failure is handled as an error: the JSON schema check, the mandatory
tests, and any test elevated to `error`. A run names its selected tests
in `run.tool.driver.rules`, whether they ran or not, except a test the
validator lacks, which only a notification names (section
#link(<tests-and-presets-the-validator-lacks>)[3.2.5]); the level of
each is its `defaultConfiguration.level`, unless
`invocation.ruleConfigurationOverrides` changes it. In a SARIF run, the
overall validation status of the CSAF document is:

+ invalid, if the run has at least one result with `kind` `fail` and
  `level` `error`, whether or not the run executed all tests;
+ valid, if it is not invalid, `invocation.executionSuccessful` is
  `true`, the run names every test of the preset `basic` of the CSAF
  version of the document and every selected test elevated to `error`,
  and each of these tests has a result with `kind` `pass` or
  `notApplicable`\;
+ undetermined, otherwise: the run lacks a test of the preset `basic`,
  at least one of the tests of rule 2 has a result with `kind` `open` or
  no result at all, or the validator did not execute successfully.

A conclusive failure decides: a document with a result of rule 1 is
invalid, also when other tests remain open, were not selected, or the
validator failed later in the run. A positive status needs every test of
the preset `basic`, and every test elevated to `error`, to have reached
a decision. A validator that lacks a mandatory test therefore gives no
valid document, as section 9.1.14 of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]
foresees with its "not implemented warning".

Whether the selected tests passed is a separate question, which the
results answer test by test. A run of other tests only, for example of
the preset `recommended` in a pipeline that checks data quality, gives
an invalid document if one of its tests fails at the level `error` (for
example after the elevation `warning-as-error`), and an undetermined one
otherwise.

The property `invocation.executionSuccessful` keeps its SARIF meaning:
whether the tool succeeded (3.20.14), not whether the document is valid.
A validator that finds errors in a document has still executed
successfully. A consumer combines the two by the rules above: a failed
run still proves a document invalid by a result of rule 1, but it cannot
show it valid, as it may have stopped before it named or ran every test
of rule 2; its notifications in `invocation.toolExecutionNotifications`
say what went wrong.

Counts of passed, failed, and skipped tests, and of errors, warnings,
and notes, can be derived from the results and are therefore not
repeated in the log.

#quote(block: true)[
Editor's note: open for the TC: whether a run should also state the
overall validation status explicitly (for example in a property bag),
including "undetermined", which rule 3 now also gives for a run in which
no test was executed; and whether results without findings should be
required or optional: rule 3 treats a missing result of a test that
decides the status like an open one, so a validator that omits such
results can never give a valid document.
]

== Test and Preset Identifiers
<test-and-preset-identifiers>
The `id` of a rule and the `ruleId` of a result name the test. For the
tests of CSAF that is the number of the section that defines the test,
for example `6.1.1` or `6.1.27.1`. Identifiers are not limited to three
numbers, and not to numbers at all:

- Tests of the standard have three or four numbers (for example
  `6.1.27.1` for a profile test of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]).
- The check against the JSON schema has the identifier `schema`, the
  name of the preset that consists of it (section 6.4 of
  \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]).
- A CSAF Additional Test has a name starting with `AdditionalTest_`
  (section 9.1.27 of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]).
- A CSAF Extension Overlay Test and a CSAF Extension Additional Test
  have names starting with `Extension_Overlay_Test_` and
  `Extension_Additional_Test_` (sections 9.1.30 and 9.1.31 of
  \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]).

The `name` of a rule is an identifier understandable to an end user
(3.49.7 of \[#link(<SARIF-v2.1.0>)[SARIF-v2.1.0]\]), and its
`shortDescription` is the title of the test (for example "Missing
Definition of Product ID"). The `name` is the kebab-case slug of that
title (for example `missing-definition-of-product-id`): the title in
lower case, with every run of characters other than letters and digits
replaced by one hyphen-minus, and no hyphen-minus at the start or the
end.

Test identifiers belong to a version of CSAF: the same section number
can name different tests in CSAF 2.0 and CSAF 2.1. A run therefore
states the CSAF version against which the document was validated, as the
property `csafVersion` in the property bag of the run (`run.properties`,
3.8 of \[#link(<SARIF-v2.1.0>)[SARIF-v2.1.0]\]), for example `"2.1"`.
When the version was chosen automatically, the property holds the
version chosen.

Presets are named as in section 6.4 of
\[#link(<CSAF-v2.1>)[CSAF-v2.1]\]: the official presets (for example
`mandatory`, `basic`, `full`, `external-request-free`), and presets with
the prefixes `x_`, `org_`, or `csaf_`. Presets are sets, and `+`
combines them as their union.

#quote(block: true)[
Editor's note: open for the TC: where a run states the requested presets
and tests (for example in `run.properties`, in `invocation.arguments`,
or as a tool component that holds the tests of one CSAF version); and
how a validator names CSAF 2.0 tests that CSAF 2.1 renamed or
renumbered.
]

== Example Validation Result
<example-validation-result>
The following SARIF log is the result of validating a CSAF 2.1 security
advisory with the tests 6.1.1, 6.1.2, 6.1.27.1, and 6.2.1, where the
request also named a test 6.9.99 that the validator does not implement.
Test 6.1.1 fails with an error, so the document is invalid, although the
run did not execute every test of the preset `basic`. Test 6.2.1 fails
with a warning, test 6.1.2 passes, and test 6.1.27.1 does not apply to a
security advisory. The run states the CSAF version 2.1 in its property
bag, and names the missing test 6.9.99 only in its notification. The log
validates against the SARIF 2.1.0 schema.

#emph[Example 1:]#box()<example-validation-result-eg-1>

```json
{
  "$schema": "https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/schemas/sarif-schema-2.1.0.json",
  "version": "2.1.0",
  "runs": [
    {
      "tool": {
        "driver": {
          "name": "example-csaf-validator",
          "version": "1.2.3",
          "informationUri": "https://validator.example.com/",
          "rules": [
            {
              "id": "6.1.1",
              "name": "missing-definition-of-product-id",
              "shortDescription": { "text": "Missing Definition of Product ID" },
              "defaultConfiguration": { "level": "error" }
            },
            {
              "id": "6.1.2",
              "name": "multiple-definition-of-product-id",
              "shortDescription": { "text": "Multiple Definition of Product ID" },
              "defaultConfiguration": { "level": "error" }
            },
            {
              "id": "6.1.27.1",
              "name": "document-notes",
              "shortDescription": { "text": "Document Notes" },
              "defaultConfiguration": { "level": "error" }
            },
            {
              "id": "6.2.1",
              "name": "unused-definition-of-product-id",
              "shortDescription": { "text": "Unused Definition of Product ID" },
              "defaultConfiguration": { "level": "warning" }
            }
          ]
        }
      },
      "properties": { "csafVersion": "2.1" },
      "invocations": [
        {
          "executionSuccessful": true,
          "toolConfigurationNotifications": [
            {
              "descriptor": { "id": "UnknownTest" },
              "associatedRule": { "id": "6.9.99" },
              "level": "warning",
              "message": { "text": "Test 6.9.99 is not implemented by this validator and was not run." }
            }
          ]
        }
      ],
      "artifacts": [
        {
          "location": { "uri": "example-company-2026-0001.json" },
          "hashes": { "sha-256": "4b1c6a9f0e8d7c2b3a5f6e7d8c9b0a1f2e3d4c5b6a7f8e9d0c1b2a3f4e5d6c7b" }
        }
      ],
      "results": [
        {
          "ruleId": "6.1.1",
          "ruleIndex": 0,
          "kind": "fail",
          "level": "error",
          "message": { "text": "Product ID CSAFPID-9080700 is referenced but not defined." },
          "locations": [
            {
              "physicalLocation": { "artifactLocation": { "index": 0 } },
              "logicalLocations": [
                { "fullyQualifiedName": "/vulnerabilities/0/product_status/known_affected/0", "kind": "value" }
              ]
            }
          ]
        },
        {
          "ruleId": "6.1.2",
          "ruleIndex": 1,
          "kind": "pass",
          "level": "none",
          "message": { "text": "Multiple Definition of Product ID: passed." }
        },
        {
          "ruleId": "6.1.27.1",
          "ruleIndex": 2,
          "kind": "notApplicable",
          "level": "none",
          "message": { "text": "Document Notes: not applicable to the document category csaf_security_advisory." }
        },
        {
          "ruleId": "6.2.1",
          "ruleIndex": 3,
          "kind": "fail",
          "level": "warning",
          "message": { "text": "Product ID CSAFPID-9080701 is defined but never used." },
          "locations": [
            {
              "physicalLocation": { "artifactLocation": { "index": 0 } },
              "logicalLocations": [
                { "fullyQualifiedName": "/product_tree/full_product_names/1/product_id", "kind": "value" }
              ]
            }
          ]
        }
      ]
    }
  ]
}
```

#pagebreak(weak: true)
= Web Service Interface
<web-service-interface>
This section recommends a common interface for validation services:
which endpoints a validation service provides, what they accept and
return, and how it reports bad requests.

The interface is resource-oriented, at level 2 of the Richardson
maturity model: resources have their own URLs, and the HTTP methods and
status codes keep their meaning \[#link(<RFC9110>)[RFC9110]\]. Listings
of tests and presets are cacheable resources, and validation results are
SARIF logs (section #link(<validation-result>)[3]). An OpenAPI
description \[#link(<OpenAPI-v3.1.0>)[OpenAPI-v3.1.0]\] of the interface
accompanies this Committee Note.

#quote(block: true)[
Editor's note: the OpenAPI description is
`schema/validation-service.openapi.yaml`\; `test/validate.py` checks it
and the examples offline.
]

== Endpoints
<endpoints>
A validation service offers the following endpoints below a base URL of
its choice. The base URL should include the major version of this
interface (for example `https://validator.example.com/api/v1`), so that
a later version can be offered next to it.

#figure(
  align(center)[#table(
    columns: (7.02%, 41.23%, 51.75%),
    align: (left,left,left,),
    table.header([Method], [Path], [Description],),
    table.hline(),
    [`GET`], [`/csaf/{csaf-version}/tests`], [Lists the tests the
    service implements for a CSAF version],
    [`GET`], [`/csaf/{csaf-version}/presets`], [Lists the presets the
    service supports for a CSAF version],
    [`GET`], [`/csaf/{csaf-version}/presets/{preset}/tests`], [Lists the
    tests of one preset],
    [`POST`], [`/validations`], [Validates the CSAF document in the
    request body],
  )]
  , kind: table
  )

The listings name the CSAF version in the path, as tests and presets
belong to a version of CSAF: a path names exactly one catalog, and an
unknown version or preset gives the status `404` (Not Found). The
validation endpoint takes the CSAF version as a query parameter instead,
because it also accepts the value `auto`, which depends on the document
in the body (section #link(<csaf-version-selection>)[4.4]).

The validation endpoint names a resource, not an action: a client
submits a document for validation, and the service answers with the
validation result.

The listings change only when the service changes. A service should
support conditional requests and caching for them: it sends `ETag` and
`Cache-Control` with a listing, and answers a request whose
`If-None-Match` names the current entity tag with `304` (Not Modified),
carrying the same `ETag` and `Cache-Control` (section 15.4.5 of
\[#link(<RFC9110>)[RFC9110]\]).

Existing services can offer these endpoints next to their current ones.
For example, the CSAF validator service of Secvisogram offers
`GET /api/v1/tests` and `POST /api/v1/validate`
(#link("https://github.com/secvisogram/csaf-validator-service")).

#quote(block: true)[
Editor's note: open for the TC: the path of the validation endpoint
(candidates: `/validate`, `/validations`, the CSAF version in the path,
one path per preset), and whether listings without a CSAF version in the
path refer to the newest version the service supports. Also open:
whether a service may keep validation results for later retrieval (`201`
(Created) with a `Location`, or asynchronous validation with `202`
(Accepted)), which needs an endpoint to retrieve them; this interface
defines none.
]

== Test and Preset Listings
<test-and-preset-listings>
The listing of tests is a JSON array of SARIF `reportingDescriptor`
objects (3.49 of \[#link(<SARIF-v2.1.0>)[SARIF-v2.1.0]\]), the same
objects that describe the tests in a validation result (section
#link(<mapping-of-test-results>)[3.2]): `id` is the test identifier
(section #link(<test-and-preset-identifiers>)[3.3]), `name` and
`shortDescription` name the test, and `defaultConfiguration.level` gives
the level of a failure. A client needs only one model for tests, whether
it reads a listing or a result.

The listing of presets is a JSON array of objects with these members:

- `name`: the name of the preset, as in section 6.4 of
  \[#link(<CSAF-v2.1>)[CSAF-v2.1]\];
- `description` (optional): what the preset is for;
- `tests`: the identifiers of the tests in the preset.

The listing of the tests of one preset has the same form as the listing
of all tests.

#emph[Example 1:]#box()<test-and-preset-listings-eg-1>

```json
[
  {
    "name": "basic",
    "description": "The JSON schema check and all mandatory tests.",
    "tests": ["schema", "6.1.1", "6.1.2", "6.1.3"]
  }
]
```

The example is shortened: the preset `basic` contains all mandatory
tests.

== Validation Request
<validation-request>
The body of a validation request is the CSAF document, as is, with the
media type `application/json`. Everything else is given in query
parameters, so that the body need not be wrapped or changed.

#figure(
  align(center)[#table(
    columns: (12.5%, 9.38%, 78.12%),
    align: (left,left,left,),
    table.header([Parameter], [Repeatable], [Description],),
    table.hline(),
    [`csaf-version`], [no], [The CSAF version to validate against:
    `auto` (the default) or a version such as `2.0` or `2.1`],
    [`preset`], [yes], [A preset whose tests are to run],
    [`test`], [yes], [A test that is to run],
    [`exclude-test`], [yes], [A test that is not to run, even if a
    preset includes it],
    [`elevation`], [yes], [An option of test result elevation (section
    6.5 of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]), such as
    `warning-as-error`],
  )]
  , kind: table
  )

The tests to run are the union of the tests of all given presets and all
given tests, without the excluded tests; each test runs once, however
often it is named. Without `preset` and `test`, the service runs the
preset `basic`.

#emph[Example 1:]#box()<validation-request-eg-1>

```http
POST /api/v1/validations?preset=basic&test=6.2.14&exclude-test=6.1.27.1&elevation=warning-as-error HTTP/1.1
Host: validator.example.com
Content-Type: application/json
Accept: application/sarif+json
```

An elevation option without further parameters applies to all executed
tests (section 6.5 of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]).

#quote(block: true)[
Editor's note: open for the TC: how a request limits an elevation option
to some tests, and whether the default without `preset` and `test` is
`basic` or the largest preset the service supports.
]

== CSAF Version Selection
<csaf-version-selection>
The parameter `csaf-version` of a validation request selects the version
of CSAF whose schema and tests apply:

- `auto` (the default): the version the document declares in
  `/document/csaf_version`\;
- an explicit version, such as `2.0` or `2.1`: that version, whatever
  the document declares.

A value `latest` (the newest version the service supports) is not
offered for validation. The result of a validation should depend only on
the document, the request, and the service version, not on the day the
request is made; and `auto` already follows the document to a newer CSAF
version. A client that wants the newest version reads the versions from
the service and names one explicitly.

The two kinds of values differ in what they depend on: an explicit
version is a property of the request, while `auto` depends on the
document in the body. This is why the validation endpoint takes the
version as a query parameter and the listings take it in the path.

#quote(block: true)[
Editor's note: open for the TC: whether a service lists the CSAF
versions it supports in a resource of its own, and whether `latest` is
needed for listings.
]

== Responses
<responses>
A validation that ran answers with the status `200` (OK) and the
validation result as a SARIF log (`application/sarif+json`, section
#link(<validation-result>)[3]), also when the document is invalid: the
request succeeded, and the result says what the tests found.

A request the service cannot validate gets an error status with a
problem detail \[#link(<RFC9457>)[RFC9457]\] as body
(`application/problem+json`):

#figure(
  align(center)[#table(
    columns: (18.5%, 81.5%),
    align: (left,left,),
    table.header([Status], [When],),
    table.hline(),
    [`400` (Bad Request)], [the body is not JSON, a query parameter has
    a value the interface does not allow, or the request names a test or
    preset the service refuses],
    [`404` (Not Found)], [a listing names a CSAF version or a preset the
    service does not support],
    [`413` (Content Too Large)], [the document is larger than the
    service accepts],
    [`415` (Unsupported Media Type)], [the body has a media type other
    than `application/json`],
    [`422` (Unprocessable Content)], [the CSAF version is `auto` and the
    document declares no CSAF version or one the service does not
    support],
  )]
  , kind: table
  )

A body that is JSON but not a valid CSAF document is not an error of the
request: the schema check finds it, and the result reports it (section
#link(<mapping-of-test-results>)[3.2]).

A test or a preset that the validation request names but the service
does not implement never passes unnoticed: the service either runs the
other tests and reports the missing ones as notifications in the result,
or rejects the request with the status `400` (section
#link(<tests-and-presets-the-validator-lacks>)[3.2.5]).

#quote(block: true)[
Editor's note: open for the TC: whether to recommend one of the two
reactions to tests and presets a validator lacks, and the `type` URIs of
the problem details.
]

== Security Considerations
<security-considerations>
A validation service receives whole CSAF documents, also documents that
are not meant for the public. Section 8 of
\[#link(<CSAF-v2.1>)[CSAF-v2.1]\] applies; this section adds what
follows from offering validation as a service.

A validation service should answer over HTTPS only (section 4.2.2 of
\[#link(<RFC9110>)[RFC9110]\]), for every endpoint. It should not answer
over unencrypted HTTP, not even with a redirect to HTTPS: by the time of
the redirect, the client has already sent the document unencrypted. This
follows section 7.1.3 of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\], which
requires an encrypted transport whenever a CSAF document crosses
organizational boundaries.

Sending a document to a validation service shares it with the operator
of the service. A client should send a document that is not labeled
TLP:CLEAR only to a service whose operator may receive it under its
label, for example a service of the issuing party itself. Such a service
should authenticate its clients by TLS client authentication, access
tokens, or another automatable method, as section 7.1.5 of
\[#link(<CSAF-v2.1>)[CSAF-v2.1]\] requires for access-protected CSAF
documents.

A validation service should not keep the documents it validates, nor the
validation results, after it has answered, and should not write either
into its logs. The results quote the document in their messages and
point into it with their locations, so they carry the label of the
document. A service that keeps documents or results all the same, for
example to diagnose a fault, should state so and protect them like the
documents.

Some tests request resources that the document names, for example the
URLs of references (the preset `non-external-request-free`, section 6.4
of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]). A service that runs them contacts
these resources on behalf of its client: the requests disclose the URLs
of a document that may not be public yet, and can reach networks that
the service sees but the client should not. A service should run such
tests only when the request selects them, and should not let them reach
addresses inside its own network.

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Appendix A. References]
<references>
This appendix contains the references that are used in this document.

While any hyperlinks included in this appendix were valid at the time of
publication, OASIS cannot guarantee their long-term validity.

#heading(level: 2, numbering: none)[A.1 Normative References]
<normative-references>
#strong[\[]#label("The following documents are referenced in such a way that some or all of their content constitutes requirements of this document.")#strong[The
following documents are referenced in such a way that some or all of
their content constitutes requirements of this document.\]]

#strong[\[]<CSAF-v2.0>#strong[CSAF-v2.0\]] #emph[Common Security
Advisory Framework Version 2.0]. Edited by Langley Rock, Stefan Hagen,
and Thomas Schmidt. 18 November 2022. OASIS Standard.
#link("https://docs.oasis-open.org/csaf/csaf/v2.0/os/csaf-v2.0-os.html").
Latest stage:
#link("https://docs.oasis-open.org/csaf/csaf/v2.0/csaf-v2.0.html").

#strong[\[]<CSAF-v2.1>#strong[CSAF-v2.1\]] #emph[Common Security
Advisory Framework Version 2.1]. Edited by Stefan Hagen and Thomas
Schmidt. 09 November 2026. OASIS Committee Specification 01.
#link("https://docs.oasis-open.org/csaf/csaf/v2.1/cs01/csaf-v2.1-cs01.html").
Latest stage:
#link("https://docs.oasis-open.org/csaf/csaf/v2.1/csaf-v2.1.html").

#strong[\[]<SARIF-v2.1.0>#strong[SARIF-v2.1.0\]] #emph[Static Analysis
Results Interchange Format (SARIF) Version 2.1.0 Plus Errata 01]. Edited
by Michael C. Fanning and Laurence J. Golding. 28 August 2023. OASIS
Standard incorporating Approved Errata.
#link("https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/sarif-v2.1.0-errata01-os-complete.html").
Latest stage:
#link("https://docs.oasis-open.org/sarif/sarif/v2.1.0/sarif-v2.1.0.html").

#heading(level: 2, numbering: none)[A.2 Informative References]
<informative-references>
#strong[\[]<GNU-CS>#strong[GNU-CS\]] #emph[GNU Coding Standards],
section 4.8 "Standards for Command Line Interfaces", Free Software
Foundation,
#link("https://www.gnu.org/prep/standards/html_node/Command_002dLine-Interfaces.html").

#strong[\[]<OpenAPI-v3.1.0>#strong[OpenAPI-v3.1.0\]] #emph[OpenAPI
Specification v3.1.0], OpenAPI Initiative, 15 February 2021,
#link("https://spec.openapis.org/oas/v3.1.0").

#strong[\[]<RFC6901>#strong[RFC6901\]] Bryan, P., Ed., Zyp, K., and M.
Nottingham, Ed., "JavaScript Object Notation (JSON) Pointer", RFC 6901,
DOI 10.17487/RFC6901, April 2013,
#link("https://www.rfc-editor.org/info/rfc6901").

#strong[\[]<RFC9110>#strong[RFC9110\]] Fielding, R., Ed., Nottingham,
M., Ed., and J. Reschke, Ed., "HTTP Semantics", STD 97, RFC 9110, DOI
10.17487/RFC9110, June 2022,
#link("https://www.rfc-editor.org/info/rfc9110").

#strong[\[]<RFC9457>#strong[RFC9457\]] Nottingham, M., Wilde, E., and S.
Dalal, "Problem Details for HTTP APIs", RFC 9457, DOI 10.17487/RFC9457,
July 2023, #link("https://www.rfc-editor.org/info/rfc9457").

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Appendix B. Acknowledgments]
<acknowledgments>
The following individuals have participated in the creation of this
document and are gratefully acknowledged:

#strong[CSAF TC Members:]

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([First Name], [Last Name], [Company],),
    table.hline(),
    [\(to be completed)], [], [],
  )]
  , kind: table
  )

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Appendix C. Revision History]
<revision-history>
Revision tracking is publicly available in the version control system at
#link("https://github.com/oasis-tcs/csaf/commits/master").
