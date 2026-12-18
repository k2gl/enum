.DEFAULT_GOAL := verify
.PHONY: install check verify

install:
	composer install --no-interaction --prefer-dist

check:
	composer check

verify: install
	composer audit --locked
	$(MAKE) check
