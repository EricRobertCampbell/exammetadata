# exammetadata — local install and authoring helpers
#
# Personal TeX tree install uses TEXMFHOME (default: $(HOME)/texmf).

TEXMFHOME ?= $(HOME)/texmf
INSTALL_DIR := $(TEXMFHOME)/tex/latex/exammetadata
STY := exammetadata.sty

PDFLATEX ?= pdflatex
PDFLATEX_FLAGS := -interaction=nonstopmode -halt-on-error

SUCCESS_FIXTURES := number-label qformat-restore
FAILURE_FIXTURES := invalid-number unknown-key

.DEFAULT_GOAL := help

.PHONY: help install-local uninstall-local example clean fixtures

help:
	@echo "Targets:"
	@echo "  help             Show this help (default)"
	@echo "  install-local    Install $(STY) into \$$TEXMFHOME/tex/latex/exammetadata/"
	@echo "  uninstall-local  Remove the personal-tree exammetadata directory"
	@echo "  example          Build example.tex (pdflatex ×2)"
	@echo "  fixtures         Compile fixtures/ and check expected outcomes"
	@echo "  clean            Remove LaTeX auxiliaries and fixture build outputs"
	@echo ""
	@echo "TEXMFHOME=$(TEXMFHOME)"

install-local: $(STY)
	mkdir -p "$(INSTALL_DIR)"
	cp "$(STY)" "$(INSTALL_DIR)/"
	@if command -v texhash >/dev/null 2>&1; then \
		texhash "$(TEXMFHOME)" || echo "warning: texhash failed for $(TEXMFHOME); package file was still installed" >&2; \
	elif command -v mktexlsr >/dev/null 2>&1; then \
		mktexlsr "$(TEXMFHOME)" || echo "warning: mktexlsr failed for $(TEXMFHOME); package file was still installed" >&2; \
	else \
		echo "warning: neither texhash nor mktexlsr found; skipped ls-R refresh for $(TEXMFHOME)" >&2; \
	fi
	@echo "Installed $(STY) -> $(INSTALL_DIR)/"

uninstall-local:
	@if [ -d "$(INSTALL_DIR)" ]; then \
		rm -rf "$(INSTALL_DIR)"; \
		echo "Removed $(INSTALL_DIR)"; \
	else \
		echo "Nothing to uninstall at $(INSTALL_DIR)"; \
	fi

example:
	$(PDFLATEX) $(PDFLATEX_FLAGS) example.tex
	$(PDFLATEX) $(PDFLATEX_FLAGS) example.tex

fixtures:
	@status=0; \
	for name in $(SUCCESS_FIXTURES); do \
		echo "fixture (expect success): $$name"; \
		if ! TEXINPUTS=.:$$TEXINPUTS $(PDFLATEX) $(PDFLATEX_FLAGS) \
			-output-directory=fixtures "fixtures/$$name.tex"; then \
			echo "FAIL: $$name expected to succeed" >&2; \
			status=1; \
			continue; \
		fi; \
		if ! diff -u "fixtures/$$name.questions.tsv.expected" "fixtures/$$name.questions.tsv"; then \
			echo "FAIL: $$name TSV mismatch" >&2; \
			status=1; \
		fi; \
	done; \
	for name in $(FAILURE_FIXTURES); do \
		echo "fixture (expect failure): $$name"; \
		if TEXINPUTS=.:$$TEXINPUTS $(PDFLATEX) $(PDFLATEX_FLAGS) \
			-output-directory=fixtures "fixtures/$$name.tex"; then \
			echo "FAIL: $$name expected to error" >&2; \
			status=1; \
		else \
			echo "ok: $$name failed as expected"; \
		fi; \
	done; \
	exit $$status

clean:
	rm -f example.aux example.log example.out example.toc \
		example.fls example.fdb_latexmk example.synctex.gz
	rm -f fixtures/*.aux fixtures/*.log fixtures/*.out fixtures/*.toc \
		fixtures/*.fls fixtures/*.fdb_latexmk fixtures/*.synctex.gz \
		fixtures/*.pdf fixtures/*.questions.tsv
