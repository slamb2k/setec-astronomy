# Lint and format checks. Needs bash, zsh, shellcheck and shfmt.
# shellcheck and shfmt don't support zsh, so the zsh script gets a syntax check only.
SH_FILES := install.sh
ZSH_FILES := setec-astronomy.zsh

.PHONY: check lint format format-check

check: lint format-check

lint:
	bash -n $(SH_FILES)
	zsh -n $(ZSH_FILES)
	shellcheck $(SH_FILES)

format:
	shfmt -w $(SH_FILES)

format-check:
	shfmt -d $(SH_FILES)
