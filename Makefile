TYPE ?= tech
TAGS ?=

.PHONY: format serve post

format:
	find ./content -type f -name "*.md" | xargs markdownlint-cli2 --fix

serve:
	hugo server --disableFastRender

# usage: make post my-new-slug [TYPE=art] [TAGS='"godot", "shaders"']
ifeq (post,$(firstword $(MAKECMDGOALS)))
SLUG := $(word 2,$(MAKECMDGOALS))
ifneq ($(SLUG),)
$(eval $(SLUG):;@:)
endif
endif

post:
	@if [ -z "$(SLUG)" ]; then echo "usage: make post <slug>"; exit 1; fi
	@dir="content/posts/$(SLUG)"; \
	if [ -e "$$dir" ]; then echo "$$dir already exists"; exit 1; fi; \
	mkdir -p "$$dir"; \
	title=$$(echo "$(SLUG)" | tr '_-' '  '); \
	{ \
		echo '---'; \
		echo "title: \"$$title\""; \
		echo "date: $$(date +%F)"; \
		echo "type: $(TYPE)"; \
		echo 'tags: [$(TAGS)]'; \
		echo '---'; \
		echo; \
	} > "$$dir/index.md"; \
	echo "created $$dir/index.md"
