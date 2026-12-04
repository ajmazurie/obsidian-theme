
.PHONY: build
build: target/obsidian.css

target/obsidian.css: src/obsidian.sass src/_settings.css $(wildcard src/_*.sass)
	@sass --no-source-map $< $@

.PHONY: clean
clean:
	@rm -rf target

.PHONY: install
install: target/obsidian.css
ifndef OBSIDIAN_VAULT
	$(error "OBSIDIAN_VAULT is undefined")
endif
	@set -e; for vault in $(OBSIDIAN_VAULT); do \
		cp $< "$$vault/.obsidian/snippets/"; \
	done
