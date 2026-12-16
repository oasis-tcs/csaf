## Single-Purpose Tools

Several conformance targets of [cite](#CSAF-v2.1) may come as tools of their own.
The following table lists the configuration each of them needs and the option that carries it:

| Conformance target                       | Configuration          | Option                 |
|:-----------------------------------------|:-----------------------|:-----------------------|
| CSAF 2.0 to CSAF 2.1 Converter           | input                  | argument               |
| CSAF 2.0 to CSAF 2.1 Converter           | output                 | `--output`, `-o`       |
| CVRF CSAF Converter                      | input                  | argument               |
| CVRF CSAF Converter                      | output                 | `--output`, `-o`       |
| CVRF CSAF Converter                      | CSAF version           | `--csaf-version`, `-C` |
| CSAF Modifier                            | modified key and value | to be decided          |
| CSAF Translator                          | language               | `--language`, `-l`     |
| CSAF Basic, Extended, and Full Validator | tests and presets      | `--test`, `-t`         |
| CSAF Downloader                          | HTTP user agent        | `--user-agent`         |

A tool that implements several of these targets as subcommands uses the same options in each subcommand.

> Editor's note: open for the TC: the options of a CSAF Modifier (for example a repeatable option for keys and values),
> and whether the TC recommends subcommand names for tools that implement several conformance targets.
