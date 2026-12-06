app_name=$(notdir $(CURDIR))
artifact_dir=$(CURDIR)/build/artifacts

clean:
	rm -rf $(artifact_dir)

init:
	npm ci

build-js:
	npm run build

bundle:
	mkdir -p $(artifact_dir)
	cd .. && tar -czf $(artifact_dir)/$(app_name).tar.gz \
	--exclude="$(app_name)/node_modules" \
	--exclude="$(app_name)/tests" \
	$(app_name)

appstore: clean init build-js bundle
