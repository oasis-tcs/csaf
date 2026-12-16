## Options

A tool should use the following names if it implements the associated functionality on the command line:

| Meaning        | Long option      | Short option | Repeatable | Comment                                                                                  |
|:---------------|:-----------------|:-------------|:-----------|:-----------------------------------------------------------------------------------------|
| Help           | `--help`         | `-h`         | no         | Prints how to use the tool, then exits                                                   |
| Version        | `--version`      | `-V`         | no         | Prints the version of the tool, then exits                                               |
| Verbose        | `--verbose`      | `-v`         | no         | More output; an alternative to a log level option                                        |
| Quiet          | `--quiet`        | `-q`         | no         | Less output: only failures and the summary                                               |
| Configuration  | `--config`       | `-c`         | no         | The configuration file to use                                                            |
| Output file    | `--output`       | `-o`         | no         | Where to write the result, instead of the standard output                                |
| Output format  | `--format`       | `-f`         | no         | The format of the result (section [sec](#output-formats))                                |
| CSAF version   | `--csaf-version` | `-C`         | no         | `auto` or a CSAF version such as `2.0` or `2.1` (section [sec](#csaf-version-selection)) |
| Test selection | `--test`         | `-t`         | yes        | A test or a preset to run (section [sec](#test-selection))                               |
| Test exclusion | `--exclude-test` |              | yes        | A test not to run, even if a selected preset includes it                                 |
| Elevation      | `--elevate`      |              | yes        | An option of test result elevation, optionally limited to some tests                     |
| Validator      | `--validator`    |              | no         | The base URL of a validation service (section [sec](#web-service-interface))             |
| Language       | `--language`     | `-l`         | no         | The target language of a CSAF translator                                                 |
| User agent     | `--user-agent`   |              | no         | The HTTP user agent of a CSAF downloader                                                 |

The short option `-V` is kept for the version, as most tools use it that way; the validator has no short option.
Options that a tool does not implement are not reserved: a tool may give their short names to other functions,
but should not give the long names a different meaning.

### Test Selection

The option `--test` takes the identifier of a test (section [sec](#test-and-preset-identifiers)) or the name of a preset;
one option for both lets presets and tests combine naturally:

```sh
csaf-validator -t basic -t 6.2.1 advisory.json
```

This runs the tests of the preset `basic` and the recommended test 6.2.1, which `basic` does not contain.
The tests to run are the union of the tests of all selected presets and all selected tests, without the excluded tests.
As in section 6.4 of [cite](#CSAF-v2.1), presets combine with `+` as their union, so `-t basic+recommended` selects the same tests as `-t extended`.
Without `--test`, a validator runs the preset `basic`.

A test or preset that the tool does not implement should never pass unnoticed:
the tool either runs the tests it can and reports the missing ones as a warning,
or refuses to run and exits with the status `2` (section [sec](#tests-and-presets-the-validator-lacks)).
A typing error in a test name thus shows, rather than silently leading to a smaller set of tests.

### Test Result Elevation{#command-line--test-result-elevation}

The option `--elevate` takes one of the options of test result elevation (section 6.5 of [cite](#CSAF-v2.1)):
`all-as-error`, `as-level-up`, `info-as-error`, `info-as-warning`, or `warning-as-error`.
Without further parameters, it applies to all executed tests.
An equals sign and a comma-separated list of tests or presets limit it to those:

```sh
csaf-validator -t extended --elevate warning-as-error=6.2.1,6.2.5 advisory.json
```

### Output Formats

The value `sarif` of `--format` selects the validation result of section [sec](#validation-result).
The value `text` (the default) selects a form for people to read, whose layout is up to the tool.
Other values are up to the tool.

### Abbreviations and Self-Description

Like `getopt_long`, a tool may accept an unambiguous prefix of a long option (for example `--form` for `--format`).
Scripts should spell options out in full, as a later version of a tool may add an option that makes a prefix ambiguous.

A tool may describe its own interface in a machine-readable form (for example with an option `--interface json`),
so that wrappers, documentation generators, and agents can learn the options without parsing the help text.

> Editor's note: open for the TC:
> a named input option (`--input`, `-i`) to pair with `--output`, or arguments only (section [sec](#arguments));
> `-t` (as used here) or `-T` for the test selection;
> whether the self-description should have a common name and format.
