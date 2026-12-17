SHELL := /bin/bash
.DEFAULT_GOAL := help

.PHONY: help inspect validate phase2-build phase2-validate

help:
	@printf '%s\n' \
	  'SteamOS ARM Edition — build targets' \
	  '  make -C build inspect          Show target metadata' \
	  '  make -C build validate         Validate build host' \
	  '  make -C build phase2-build     Build ARM64 rootfs with Docker/QEMU' \
	  '  make -C build phase2-validate  Validate a previously built rootfs' \
	  '' \
	  'The Phase 2 artifact is a root filesystem only, not a bootable CM1406 image.'

inspect:
	@set -a; source config/cm1406.env; set +a; \
	printf 'Target: %s (%s, %s, %s)\n' "$$TARGET_NAME" "$$TARGET_BOARD" "$$TARGET_SOC" "$$TARGET_ARCH"; \
	printf 'Base: %s %s (%s)\n' "$$TARGET_BASE_DISTRO" "$$TARGET_BASE_RELEASE" "$$TARGET_BASE_ARCH"; \
	printf 'Upstream reference: %s v%s\n' "$$UPSTREAM_REPOSITORY" "$$UPSTREAM_VERSION"

validate:
	@bash ./scripts/check-environment.sh

phase2-build:
	@bash ./scripts/build-arm64-rootfs.sh ../dist/phase2

phase2-validate:
	@bash ./scripts/validate-phase2-rootfs.sh ../dist/phase2
