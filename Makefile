STORE_ID := routine

# Checkout of the web app (its-ash/workout.itsash.in), for `make import`.
WEB ?= ../../workout.itsash.in

.PHONY: run build clean test import

run:
	flutter pub get && flutter run

build:
	flutter pub get && flutter build apk --release --target-platform android-arm64

test:
	flutter analyze && flutter test

# Re-pick exercise demos and copy only the used GIFs from the web dataset.
import:
	dart run tool/import_web.dart $(WEB)

clean:
	flutter clean
	rm -rf dist

# deploy, release, bump, store-check, store-meta, version
EXTRA_ASSETS := dist/workout.apk
RELEASE_DEPS := legacy-asset

legacy-asset:
	@mkdir -p dist && cp "$(APK)" dist/workout.apk

include store.mk
