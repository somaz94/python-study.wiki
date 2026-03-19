.PHONY: help post-status post-commit post-push

# Default target
help: ## Show available commands
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

# Wiki content directories
WIKI_DIRS := Basic Intermediate Advanced

post-status: ## Show new, modified, and deleted wiki pages
	@echo "=== New pages ==="
	@git ls-files --others --exclude-standard $(WIKI_DIRS) '*.md' 2>/dev/null || true
	@echo ""
	@echo "=== Modified pages ==="
	@git diff --name-only $(WIKI_DIRS) 2>/dev/null || true
	@git diff --name-only Home.md 2>/dev/null || true
	@echo ""
	@echo "=== Staged pages ==="
	@git diff --cached --name-only $(WIKI_DIRS) 2>/dev/null || true
	@git diff --cached --name-only Home.md 2>/dev/null || true

post-commit: ## Auto-commit wiki changes with generated message
	@NEW_FILES=$$({ git ls-files --others --exclude-standard '*.md'; git diff --cached --no-renames --diff-filter=A --name-only '*.md'; } 2>/dev/null | sort -u | grep '\.md$$'); \
	MOD_FILES=$$({ git diff --name-only '*.md'; git diff --cached --no-renames --diff-filter=M --name-only '*.md'; } 2>/dev/null | sort -u | grep '\.md$$'); \
	DEL_FILES=$$({ git ls-files --deleted '*.md'; git diff --cached --no-renames --diff-filter=D --name-only '*.md'; } 2>/dev/null | sort -u | grep '\.md$$'); \
	ALL_FILES=""; \
	[ -n "$$NEW_FILES" ] && ALL_FILES="$$NEW_FILES"; \
	[ -n "$$MOD_FILES" ] && ALL_FILES="$$ALL_FILES $$MOD_FILES"; \
	[ -n "$$DEL_FILES" ] && ALL_FILES="$$ALL_FILES $$DEL_FILES"; \
	ALL_FILES=$$(echo "$$ALL_FILES" | xargs); \
	if [ -z "$$ALL_FILES" ]; then \
		echo "No wiki changes to commit."; \
		exit 0; \
	fi; \
	\
	for f in $$ALL_FILES; do \
		git add "$$f"; \
	done; \
	\
	NEW_COUNT=0; MOD_COUNT=0; DEL_COUNT=0; \
	[ -n "$$NEW_FILES" ] && NEW_COUNT=$$(echo "$$NEW_FILES" | wc -l | tr -d ' '); \
	[ -n "$$MOD_FILES" ] && MOD_COUNT=$$(echo "$$MOD_FILES" | wc -l | tr -d ' '); \
	[ -n "$$DEL_FILES" ] && DEL_COUNT=$$(echo "$$DEL_FILES" | wc -l | tr -d ' '); \
	TOTAL=$$((NEW_COUNT + MOD_COUNT + DEL_COUNT)); \
	\
	if [ "$$TOTAL" -eq 1 ]; then \
		FILE=$$(echo "$$ALL_FILES" | tr ' ' '\n' | head -1); \
		PAGE=$$(basename "$$FILE" .md | sed 's/^KR_//'); \
		LEVEL=$$(echo "$$FILE" | awk -F/ '{print $$1}'); \
		if echo "$$FILE" | grep -q "^Home"; then LEVEL="Home"; fi; \
		if [ -n "$$NEW_FILES" ] && echo "$$NEW_FILES" | grep -q "$$FILE"; then \
			MSG="wiki($$LEVEL): add $$PAGE"; \
		elif [ -n "$$DEL_FILES" ] && echo "$$DEL_FILES" | grep -q "$$FILE"; then \
			MSG="wiki($$LEVEL): remove $$PAGE"; \
		else \
			MSG="wiki($$LEVEL): update $$PAGE"; \
		fi; \
	else \
		PARTS=""; \
		[ "$$NEW_COUNT" -gt 0 ] && PARTS="add $$NEW_COUNT"; \
		[ "$$MOD_COUNT" -gt 0 ] && { [ -n "$$PARTS" ] && PARTS="$$PARTS, "; PARTS="$${PARTS}update $$MOD_COUNT"; }; \
		[ "$$DEL_COUNT" -gt 0 ] && { [ -n "$$PARTS" ] && PARTS="$$PARTS, "; PARTS="$${PARTS}remove $$DEL_COUNT"; }; \
		LEVELS=$$(echo "$$ALL_FILES" | tr ' ' '\n' | awk -F/ '{print $$1}' | sort -u | tr '\n' ',' | sed 's/,$$//; s/,/, /g'); \
		PAGES=$$(echo "$$ALL_FILES" | tr ' ' '\n' | xargs -I{} basename {} .md | sed 's/^KR_//' | tr '\n' ',' | sed 's/,$$//; s/,/, /g'); \
		MSG="wiki($$LEVELS): $$PARTS - $$PAGES"; \
	fi; \
	\
	echo "Commit: $$MSG"; \
	git commit -m "$$MSG"; \
	echo "Done!"

post-push: post-commit ## Auto-commit and push wiki changes
	git push
