.POSIX:
.SILENT:
.DEFAULT_GOAL = check

# CSAF 2.1 derive and check (see README.md): records/ are authored, csaf_2.1/ is compared with what they give.
#   make check   compare: every derived file the same as in csaf_2.1/, or a known difference (run before committing)
#   make apply   write the derived files into csaf_2.1/ and the views here (after editing a record)
#   make views   write only views/ (applicability, presets, findings)
# Needs Python 3.11+ with PyYAML, e.g. python=$$(PYENV_VERSION=csaf-2.1-dev-py-3-14-5 pyenv which python).

python ?= python3

.PHONY: check apply views
check:
	$(python) -I bin/derive.py check

apply:
	$(python) -I bin/derive.py apply

views:
	$(python) -I bin/derive.py views
