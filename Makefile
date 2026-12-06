app_name=$(notdir $(CURDIR))
artifact_dir=$(CURDIR)/build/artifacts

init:
	npm ci

build-js:
	npm run build

bundle:
	mkdir -p $(artifact_dir)
	tar -czf $(artifact_dir)/$(app_name).tar.gz \
	--exclude="../$(app_name)/node_modules" \
	--exclude="../$(app_name)/tests" \
	../$(app_name)

appstore: init build-js bundle
