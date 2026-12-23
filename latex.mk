# Shared build targets. In the project's Makefile:
#   MAIN = main                 # main .tex file, without the extension
#   include latex-docker/latex.mk
# Use the TeX installed on this machine instead of Docker with: make LOCAL=1

TEX_IMAGE ?= texlive/texlive:TL2025-historic
export TEX_IMAGE

TEXDOCK := $(dir $(lastword $(MAKEFILE_LIST)))texdock

ifdef LOCAL
RUN =
else
RUN = $(TEXDOCK)
endif

.PHONY: pdf watch shell pull clean distclean help

pdf: ## Build the PDF into build/
	$(RUN) latexmk -pdf -interaction=nonstopmode -halt-on-error $(MAIN).tex

watch: ## Rebuild continuously on file changes
	$(RUN) latexmk -pdf -pvc -view=none -interaction=nonstopmode $(MAIN).tex

shell: ## Interactive shell inside the container
	$(TEXDOCK) bash

pull: ## Download the TeX Live image
	docker pull $(TEX_IMAGE)

clean: ## Remove auxiliary files, keep the PDF
	$(RUN) latexmk -c $(MAIN).tex

distclean: ## Remove everything generated
	rm -rf build

help: ## List targets
	@grep -hE '^[a-z]+:.*##' $(MAKEFILE_LIST) | sed 's/:.*## /\t/'
