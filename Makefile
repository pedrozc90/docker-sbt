.DEFAULT_GOAL := help

# -- variables -----------------

IMAGE := pedrozc90/sbt

# -- help ---------------------

.PHONY: help
help: ## list all commands
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

# -- docker -------------------

.PHONY: build
build: ## build test image
	docker build --no-cache --network host --tag $(IMAGE):test .

.PHONY: run
run: ## open a shell in the test image
	docker run -it --rm --user runner --name sbt $(IMAGE):test bash

.PHONY: clean
clean: ## remove test image
	docker image rm $(IMAGE):test

# -- release ------------------

.PHONY: release
release: ## tag and push a version, github actions publishes the image (make release version=v1.1.1)
	@echo "$(version)" | grep -qE '^v[0-9]+\.[0-9]+\.[0-9]+$$' \
		|| { echo "usage: make release version=v1.1.1"; exit 1; }
	git tag $(version)
	git push origin $(version)
