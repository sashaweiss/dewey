# `make release` reads the notary profile from release-identity.json:
# {
#   "notaryProfile": "..."
# }

.PHONY: release

# Set VERBOSE (e.g., `make release VERBOSE=1`) to show each step's output.
VERBOSE :=

# Extra dewey-release flags go in ARGS, e.g. `make release ARGS=--dry-run`.
# Build and run separately, not with `swift run` because `swiftly` may set env
# vars that mess with xcodebuild.
release:
	@swift build $(if $(VERBOSE),,--quiet) --package-path DeweyRelease
	@$$(swift build --package-path DeweyRelease --show-bin-path)/dewey-release \
		$(if $(VERBOSE),--verbose) $(ARGS)
