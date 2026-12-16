# Delivery Items

This folder holds the versioned delivery items built from the sources in `edit/` by `make release`.

| File                                         | Description                                             |
|:---------------------------------------------|:--------------------------------------------------------|
| `csaf-tool-interop-v1.0-draft.md`            | GFM+ formatted prose                                    |
| `csaf-tool-interop-v1.0-draft.html`          | Standalone HTML, post-processed by `nide inject`        |
| `csaf-tool-interop-v1.0-draft.pdf`           | PDF compiled via typst                                  |
| `csaf-tool-interop-v1.0-draft.typ`           | Typst source produced by pandoc                         |
| `csaf-tool-interop-v1.0-draft.ir.json`       | nide internal representation of the assembled sources   |
| `csaf-tool-interop-v1.0-draft.pdf.sha256`    | SHA-256 checksum of the PDF                             |
| `csaf-tool-interop-v1.0-draft.pdf.blake3`    | BLAKE3 checksum of the PDF (when `b3sum` is available)  |
| `csaf-tool-interop-v1.0-draft.manifest.json` | nide manifest: hashes of sources, outputs, toolchain    |
| `style/`                                     | Stylesheets of the HTML channel (see `style/README.md`) |
