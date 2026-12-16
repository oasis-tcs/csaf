# The Prose Folder

This folder holds the editorial sources and versioned delivery items of the Committee Note.

| Subfolder | Purpose                                                                               |
|:----------|:--------------------------------------------------------------------------------------|
| `edit/`   | Authoring workspace: sources, configuration, and build tooling; see `edit/README.md`  |
| `media/`  | The OASIS logo for local rendering                                                    |
| `share/`  | Versioned delivery items built from `edit/`; see `share/README.md`                    |

To build all channels and verify the manifest, run from `edit/`:

    make release
