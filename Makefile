app_name=$(notdir $(CURDIR))
build_dir=$(CURDIR)/build/artifacts

init:
  npm ci

build-js:
  npm run build

bundle:
  tar -czf $(build_dir)/$(app_name).tar.gz \
  --exclude="../$(app_name)/node_modules" \
  --exclude="../$(app_name)/tests" \
  ../$(app_name)

appstore: init build-js bundle
