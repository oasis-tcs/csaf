# Command Line Interface

This section recommends names for the options of command line tools that implement CSAF conformance targets,
and how such tools take their arguments and report their outcome.
As the CSAF ecosystem grows, users combine tools of different vendors in scripts and pipelines;
common names let them switch tools without rewriting those scripts.

The recommendations grew from issue 1230 of the CSAF TC.
They follow the GNU Coding Standards for command line interfaces [cite](#GNU-CS):
long options start with two dashes, short options with one dash and a single letter.

A tool may implement one conformance target, or several as subcommands (for example `csaf-tool validate` and `csaf-tool convert`).
The recommendations apply to each tool and to each subcommand alike.
