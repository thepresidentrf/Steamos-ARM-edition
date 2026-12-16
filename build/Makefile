SHELL := /bin/bash
.DEFAULT_GOAL := help

.PHONY: help inspect validate

help:
	@printf '%s\n' \
	  'SteamOS ARM Edition — safe build preparation' \
	  '  make -C build inspect   Show target and pinned upstream metadata' \
	  '  make -C build validate  Check host architecture and required tools' \
	  '  make -C build help      Show this help' \
	  '' \
	  'No image build or disk-writing target exists yet.'

inspect:
	@set -a; source config/cm1406.env; set +a; \
	printf 'Target: %s (%s, %s, %s)\n' "$$TARGET_NAME" "$$TARGET_BOARD" "$$TARGET_SOC" "$$TARGET_ARCH"; \
	printf 'Upstream: %s v%s\nCommit: %s\nLicense: %s\n' "$$UPSTREAM_REPOSITORY" "$$UPSTREAM_VERSION" "$$UPSTREAM_COMMIT" "$$UPSTREAM_LICENSE"; \
	printf 'Installer mode: %s\n' "$$UPSTREAM_INSTALLER_MODE"

validate:
	@bash ./scripts/check-environment.sh
