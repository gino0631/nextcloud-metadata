app_name=$(notdir $(CURDIR))
artifact_dir=$(CURDIR)/build/artifacts

clean:
	rm -rf $(artifact_dir)

init:
	npm ci

build-js:
	npm run build

appstore: clean init build-js
	mkdir -p $(artifact_dir)
	cd .. && tar -czf $(artifact_dir)/$(app_name).tar.gz \
	--exclude="$(app_name)/.*" \
	--exclude="$(app_name)/build" \
	--exclude="$(app_name)/node_modules" \
	--exclude="$(app_name)/src" \
	--exclude="$(app_name)/tests" \
	--exclude="$(app_name)/Makefile" \
	--exclude="$(app_name)/*.config.js" \
	--exclude="$(app_name)/package*.json" \
	$(app_name)
