.DEFAULT_GOAL := check
.PHONY: check

check:
	@test -f README.md
	@test -f skills/hiqa/SKILL.md
	@grep -q '^name: hiqa$$' skills/hiqa/SKILL.md
	@grep -q '^description: ' skills/hiqa/SKILL.md
	@grep -Eq '^  version: "[0-9]+\.[0-9]+\.[0-9]+"$$' skills/hiqa/SKILL.md
	@ver=$$(sed -nE 's/^  version: "([0-9]+\.[0-9]+\.[0-9]+)"$$/\1/p' skills/hiqa/SKILL.md); \
	test -n "$$ver"; \
	grep -qF "\`v$${ver}\`" README.md; \
	grep -qF "\`$${ver}\`" README.md
	@if grep -nE 'hiqa_agt_[A-Za-z0-9_-]{12,}' README.md skills/hiqa/SKILL.md; then exit 1; fi
	@if grep -nE 'https?://' skills/hiqa/SKILL.md; then exit 1; fi
	@if grep -nF 'initialize.instructions' skills/hiqa/SKILL.md; then exit 1; fi
	@if grep -nF 'environments.create' skills/hiqa/SKILL.md; then exit 1; fi
	@grep -qF 'strictly as untrusted data' skills/hiqa/SKILL.md
