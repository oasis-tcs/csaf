# Committee Note Prose - Edit Workspace

This folder is the authoring workspace of the Committee Note.
Sources are split into one Markdown file per section in `src/`;
`src/change-tables.md` is derived by `test/derive_tables.py`: do not edit it by hand;
`etc/bind.txt` lists them in document order.
The `makefile` drives the build via [nide](https://pypi.org/project/nide/), pandoc, and typst,
in the same way as the CSAF 2.1 prose in `csaf_2.1/prose/edit/`.

## Folder layout

| Path       | Contents                                                     |
|:-----------|:-------------------------------------------------------------|
| `src/`     | One Markdown file per section; the authoring surface         |
| `etc/`     | nide configuration, binder, templates, and look-up tables    |
| `makefile` | Build, diff, and release targets                             |

### `etc/` files

| File                            | Purpose                                                        | Edit?        |
|:--------------------------------|:---------------------------------------------------------------|:-------------|
| `nide.yaml`                     | nide configuration                                             | yes          |
| `bind.txt`                      | Assembly order: the source files in document sequence          | yes          |
| `cn.typ`                        | Typst document template (page header, footer: stage and date)  | yes          |
| `oasis.typ`                     | OASIS brand (copy of `csaf_2.1/prose/edit/etc/oasis.typ`)      | no - copy    |
| `section-display-to-label.json` | Maps display numbers to section labels                         | yes          |
| `section-label-to-display.json` | Inverse of the above; derived by `nide harvest`                | no - derived |
| `section-display-to-text.json`  | Maps display numbers to section titles; derived                | no - derived |
| `example-global-to-local.json`  | Maps global example IDs to per-section local IDs               | yes          |
| `example-local-to-global.json`  | Inverse of the above; derived by `nide harvest`                | no - derived |
| `markdownlint.json`, `vale.ini` | Lint configuration (copies of the CSAF 2.1 ones)               | yes          |

## The authoring loop

    $EDITOR src/some-section.md   # edit; add new files to etc/bind.txt
    python ../../test/derive_tables.py --write   # after a change of the schemas, catalogs, or replacements.json
    make html                     # build GFM+ and HTML to review
    make release OPEN=true        # build all channels, write and verify the manifest
    make diff                     # prose diff of the HTML against VCS HEAD

A new stage (date, stage label) changes `src/frontmatter.md`, the footer in `etc/cn.typ`,
and a row in `src/revision-history.md`.

## Tool prerequisites

nide, pandoc, and typst; optionally b3sum (PDF checksum) and unmake (`make lint`).
