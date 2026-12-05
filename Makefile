app_name=$(notdir $(CURDIR))
build_dir=$(CURDIR)/build/artifacts

init:
<<<<<<< HEAD
	npm ci

build-js:
	npm run build

bundle:
	tar -czf $(build_dir)/$(app_name).tar.gz \
	--exclude="../$(app_name)/node_modules" \
	--exclude="../$(app_name)/tests" \
	../$(app_name)
=======
  npm ci

build-js:
  npm run build

bundle:
  tar -czf $(build_dir)/$(app_name).tar.gz \
  --exclude="../$(app_name)/node_modules" \
  --exclude="../$(app_name)/tests" \
  ../$(app_name)
>>>>>>> 03d729a65103b723833af0c21fb8690543993307

appstore: init build-js bundle
