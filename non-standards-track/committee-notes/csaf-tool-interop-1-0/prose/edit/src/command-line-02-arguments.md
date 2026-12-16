## Arguments

What follows the options are the arguments: the files, URLs, or domains that the tool operates on.
A tool that takes CSAF documents takes them as arguments, so that shells expand patterns and scripts pass lists:

```sh
csaf-validator -f sarif -o results.sarif advisories/*.json
```

A single dash (`-`) as an argument stands for the standard input, and two dashes (`--`) end the options,
so that an argument may start with a dash.

A validator that validates several documents in one invocation reports one run per document in one SARIF log (section [sec](#sarif-as-result-format)).

### Exit Status

The exit status tells scripts the outcome without parsing any output:

| Exit status | Meaning                                                                                                             |
|:------------|:--------------------------------------------------------------------------------------------------------------------|
| `0`         | The tool succeeded; for a validator, no document is invalid: each is valid or undetermined                          |
| `1`         | The tool succeeded, and a validator found at least one invalid document (section [sec](#overall-validation-status)) |
| `2`         | The tool could not do its work: an unknown option, a test it refuses, a missing file, or an internal error          |

This follows tools such as `diff` and `grep`, which use `1` for a negative answer and `2` for trouble.
An undetermined document, for example after a run of only the preset `recommended`, gives `0`:
the exit status answers whether a document was found invalid; the validation result tells valid from undetermined.
