.PHONY: patch minor major release help test test-plugin

help:
	@echo "Release workflow:"
	@echo "  make patch                  # bump x.y.Z+1"
	@echo "  make minor                  # bump x.Y+1.0"
	@echo "  make major                  # bump X+1.0.0"
	@echo "  make release                # print current version"
	@echo "  make release VERSION=1.2.3  # set exact version"
	@echo ""
	@echo "Each target bumps Claude + Codex plugin.json versions in lockstep and"
	@echo "regenerates CHANGELOG.MD. Review, commit, tag, and push manually."
	@echo ""
	@echo "Testing:"
	@echo "  make test                   # package invariants"

patch minor major:
	@./dev/release.sh $@

release:
	@if [ -n "$(VERSION)" ]; then \
		./dev/release.sh set "$(VERSION)"; \
	else \
		./dev/release.sh current; \
	fi

# Package invariants: manifests, skill surface, no retired lifecycle references.
test-plugin:
	@bash dev/test-plugin.sh

test: test-plugin
