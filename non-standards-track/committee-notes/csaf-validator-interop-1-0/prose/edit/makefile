.POSIX:
.SILENT:
.DEFAULT_GOAL = build

build_root = build/
OPEN ?= open

target_gfm_plus = gfm-plus

shared = ../share/
artifact_stem = csaf-validator-interop-v1.0-draft

out_gfm_plus      = $(shared)$(artifact_stem).md
out_html          = $(shared)$(artifact_stem).html
out_ir            = $(shared)$(artifact_stem).ir.json
out_manifest      = $(shared)$(artifact_stem).manifest.json
out_pdf           = $(shared)$(artifact_stem).pdf
out_pdf_sha256    = $(shared)$(artifact_stem).pdf.sha256
out_pdf_blake3    = $(shared)$(artifact_stem).pdf.blake3
out_typst         = $(shared)$(artifact_stem).typ

.PHONY: all
all: lint build

.PHONY: lint
lint:
	command -v unmake >/dev/null 2>&1 || { echo >&2 "make lint requires unmake but it's not installed - you can install with: 'cargo install unmake'.  Aborting."; exit 1; }
	unmake makefile

.PHONY: render
render: html

.PHONY: sections
sections:
	nide harvest

.PHONY: gfm-plus
gfm-plus: sections
	nide assemble && \
	  cp -p build/ir.json $(out_ir) && \
	  nide render -t $(target_gfm_plus) && \
	  cp -p build/gfm-plus.md $(out_gfm_plus) && \
	  printf "Rendered user facing delivery item in markdown format:\n" && \
	  ls -l $(out_gfm_plus) $(out_ir)

.PHONY: html
html: gfm-plus
	command -v pandoc >/dev/null 2>&1 || { echo >&2 "make html requires pandoc but it's not installed - you can get help on installing at https://pandoc.org.  Aborting."; exit 1; }
	nide render -t html && \
	  pandoc -f markdown+definition_lists -t html build/html.md --columns=345 --css style/base.css --css style/skin.css --standalone -o build/pandoc.html && \
	  nide inject && \
	  cp -a build/injected.html $(out_html) && \
	  printf "Rendered user facing delivery item in html format:\n" && \
	  ls -l $(out_html)

.PHONY: pdf
pdf:
	command -v pandoc >/dev/null 2>&1 || { echo >&2 "make pdf requires pandoc but it's not installed - you can get help on installing at https://pandoc.org.  Aborting."; exit 1; }
	command -v typst >/dev/null 2>&1 || { echo >&2 "make pdf requires typst but it's not installed - you can get help on installing at https://typst.app.  Aborting."; exit 1; }
	nide assemble
	nide render -t typst
	mkdir -p build/images
	cp -p ../media/OASISLogo-v3.0.png build/images/
	pandoc -f markdown+definition_lists -t typst --standalone --template etc/cn.typ --lua-filter build/nide-columns.lua build/typst.md -o build/typst.typ
	typst compile --root . build/typst.typ build/cn-typst.pdf
	cp -p build/cn-typst.pdf $(out_pdf)
	cp -p build/typst.typ $(out_typst)
	shasum -a 256 $(out_pdf) > $(out_pdf_sha256)
	{ command -v b3sum >/dev/null 2>&1 && b3sum $(out_pdf) > $(out_pdf_blake3); } || \
	  { [ -f $(out_pdf_blake3) ] && printf "WARNING: b3sum not installed — $(out_pdf_blake3) is stale.\n" || true; }
	$(OPEN) $(out_pdf)

.PHONY: release
release: html pdf
	nide manifest
	nide validate
	printf "Release complete. Manifest verified.\n"
	cp -a build/manifest.json $(out_manifest)
	ls -l $(shared)$(artifact_stem).*

.PHONY: build
build: render status

.PHONY: status
status:
	printf "Current version control status:\n"
	-git status --short .

.PHONY: clean
clean:
	rm -f build/*.md build/*.html build/*.json build/*.lua build/*.typ \
	  build/cn-typst.pdf
	rm -fr build/images/ build/render/

.PHONY: distclean
distclean: clean
	rm -fr $(build_root)

.PHONY: diff
diff:
	nide diff --mode prose $(out_html) || true

.PHONY: diff-repro
diff-repro:
	nide diff --mode repro $(out_pdf) || true
