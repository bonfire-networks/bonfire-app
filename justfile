# recipes for the `just` command runner: https://just.systems
# how to install: https://github.com/casey/just#packages

# we load all vars from .env file into the env of just commands
set dotenv-load
# and export just vars as env vars
set export

## Main configs - override these using env vars

# what flavour do we want?
FLAVOUR := env_var_or_default('FLAVOUR', "ember")
# the flavour CI tests when no other is picked, and whose build makes the docs and the localisation annotations (read by .github/workflows and `flavours-affected`)
CI_FLAVOUR := env_var_or_default('CI_FLAVOUR', "community")
# the Erlang/OTP and Elixir versions in .tool-versions (Elixir without its `-otp-NN` suffix), which CI installs too
ERLANG_TOOL_VERSION := `awk '$1 == "erlang" {print $2}' .tool-versions`
ELIXIR_TOOL_VERSION := `awk '$1 == "elixir" {sub(/-otp-.*/, "", $2); print $2}' .tool-versions`
# FLAVOUR_PATH := env_var_or_default('FLAVOUR_PATH', "flavours/" + FLAVOUR)

# do we want to use Docker? set as env var:
# - WITH_DOCKER=total : use docker for everything (default)
# - WITH_DOCKER=easy : use docker for services like the DB & compiled utilities 
# - WITH_DOCKER=no : please no
WITH_DOCKER := env_var_or_default('WITH_DOCKER', "total")

# with WITH_DOCKER=no, where do the services come from? set as env var:
# - WITH_NIX=flake : postgres and meilisearch from the nix devShell
# - unset : they run bare-metal or on another host, and are not managed here
WITH_NIX := env_var_or_default('WITH_NIX', "")

MIX_ENV := env_var_or_default('MIX_ENV', "dev")
CI := env_var_or_default('CI', "false")

APP_NAME := "bonfire"

APP_DOCKER_REPO := "bonfirenetworks/"+APP_NAME
APP_DOCKER_REPO_ALT := "ghcr.io/bonfire-networks/bonfire-app"

ARCH_JUST := arch()
NUM_CPU := num_cpus()
ARCH := env_var_or_default('ARCH', if ARCH_JUST == "x86_64" { "amd64" } else { ARCH_JUST })
BORE_SERVER := env_var_or_default('BORE_SERVER', "dev.bonfire.cafe")
APP_DOCKER_IMAGE := env_var_or_default('APP_DOCKER_IMAGE', APP_DOCKER_REPO + ":latest-" + FLAVOUR + "-" + ARCH)
DB_DOCKER_VERSION := env_var_or_default('DB_DOCKER_VERSION', "17-3.5") 
# NOTE: we currently only use features available in Postgres 12+, though a more recent version is recommended if possible (before 17, a new database needs DB_INITDB_ARGS=--encoding=UTF8)
# WARNING: don't switch an existing database between a Debian image and an Alpine one: they sort text differently, which can break its text indexes. Databases created with the builtin locale (the default for new ones on Postgres 17+) are safe to switch
DB_DOCKER_IMAGE := env_var_or_default('DB_DOCKER_IMAGE', if ARCH == "aarch64" { "ghcr.io/baosystems/postgis:"+DB_DOCKER_VERSION } else { "postgis/postgis:"+DB_DOCKER_VERSION+"-alpine" })
# postgres or yugabyte
DB_ADAPTER := env_var_or_default('DB_ADAPTER', "postgres")

# DB_DOCKER_IMAGE := env_var_or_default('DB_DOCKER_IMAGE', "supabase/postgres")
# ELIXIR_DOCKER_IMAGE := env_var_or_default('ELIXIR_DOCKER_IMAGE', env_var_or_default('ELIXIR_VERSION', "1.17") +"-erlang-"+env_var_or_default('ERLANG_VERSION', "27")+"-alpine-"+env_var_or_default('ALPINE_VERSION', "3.20")) # NOTE: done in `docker-cmd` command instead

# GRAPH_DB_URL := if WITH_DOCKER != "total" { env_var_or_default('GRAPH_DB_URL', "bolt://localhost:7687") } else { env_var_or_default('GRAPH_DB_URL', "bolt://graph:7687") } 

## Other configs - edit these here if necessary
CLONES_EXTENSIONS_PATH := "extensions/"
CLONES_EXTRA_PATH := "forks/"
CLONES_PATHS := CLONES_EXTENSIONS_PATH + " " + CLONES_EXTRA_PATH
APP_VSN_EXTRA := "beta"
APP_REL_DOCKERFILE :="Dockerfile.release"
APP_REL_DOCKERCOMPOSE :="docker-compose.release.yml"
APP_REL_CONTAINER := APP_NAME + "_release"
WEB_CONTAINER := APP_NAME +"_web"
APP_VSN := `grep -m 1 'version:' mix.exs | cut -d '"' -f2`
APP_BUILD := env_var_or_default('APP_BUILD', `git rev-parse --short HEAD || echo unknown`)
MIX_OS_DEPS_COMPILE_PARTITION_COUNT := env_var_or_default('MIX_OS_DEPS_COMPILE_PARTITION_COUNT', `echo $(( ($(sysctl -n hw.ncpu 2>/dev/null || nproc 2>/dev/null || echo 4)) / 2 ))`)
UID := `id -u`
GID := `id -g`
PUBLIC_PORT := env_var_or_default('PUBLIC_PORT', '4000')
DOCKER_EXT_NETWORK := env_var_or_default('DOCKER_EXT_NETWORK', 'bonfire_default')
DOCKER_EXT_NETWORK_BOOL := if DOCKER_EXT_NETWORK == "bonfire_default" { "false" } else { "true" }
TUNNEL_SUBDOMAIN := env_var_or_default('TUNNEL_SUBDOMAIN', 'bonfire-test')
# The local reference RMS provider (rms_fasp, run from a clone next to this app), for `test-fasp-live` and `dev-fasp`: its URL, its clone, and the command prefix that runs a Ruby snippet in it. What is specific to rms_fasp (its environment, starting it, the Ruby that removes its servers) lives in the clone, as the untracked `bin/local` (`bin/local server`, `bin/local run '<ruby>'`, `bin/local remove-servers <base_url>`, ...): the recipes below call that
export RMS_FASP_DIR := env_var_or_default('RMS_FASP_DIR', justfile_directory() + '/../rms_fasp')
# Folder of the clone of the ActivityPub Fuzzer, for `dev-fuzz-federate-tunnel`
export AP_FUZZER_DIR := env_var_or_default('AP_FUZZER_DIR', justfile_directory() + '/../activitypub-fuzzer')
export FASP_LIVE_URL := env_var_or_default('FASP_LIVE_URL', 'http://localhost:3000')
export FASP_LIVE_RUNNER := env_var_or_default('FASP_LIVE_RUNNER', RMS_FASP_DIR + '/bin/local run')

PROXY_CADDYFILE_PATH := if PUBLIC_PORT == "443" { "./config/deploy/Caddyfile2-https" } else { "./config/deploy/Caddyfile2" }

ENV_ENV := if MIX_ENV == "test" { "dev" } else { MIX_ENV }

## Configure just
# choose shell for running recipes
set shell := ["bash", "-uc"]
# set shell := ["bash", "-uxc"]
# support args like $1, $2, etc, and $@ for all args
set positional-arguments


#### GENERAL SETUP RELATED COMMANDS ####

help:
	@echo "Just commands for Bonfire:"
	@just --list

commands:
	@echo "TODO"

# Initialise env files, and create some required folders, files and softlinks
config:
	@just flavour $FLAVOUR

# Initialise a specific flavour, with its env files, and create some required folders, files and softlinks
@flavour select_flavour: 
	echo "Switching to flavour '$select_flavour' in $MIX_ENV env..."
	just _reset_flavour
	just _config_flavour {{select_flavour}}
	just _pre-setup {{select_flavour}}
	printf "\nYou can edit your config for flavour '{{select_flavour}}' in /.env (tip: use 'just secrets' to generate the necessary random strings)\n"
	printf "\nAnd make sure to finish the flavour setup with 'just setup'.\n" 
# FIXME: figure out how to re-read the .env so the flavour etc are correct without having to split into two commands.

init services="db search": 
	@echo "Light that fire! $APP_NAME with $FLAVOUR flavour in $MIX_ENV - docker:$WITH_DOCKER - $APP_VSN - $APP_BUILD - {{os_family()}}/{{os()}} on {{ARCH}} - parallelize deps compilation: {{MIX_OS_DEPS_COMPILE_PARTITION_COUNT}}"
	@just _pre_init 
	@just services "{{services}}"

@config-basic select_flavour=FLAVOUR:
	echo "Setting up flavour '$select_flavour' in $MIX_ENV env..."
	just _config_flavour $select_flavour
# just setup
# echo "Setup done."

setup:
	{{ if MIX_ENV == "prod" { "just setup-prod" } else { "just setup-dev" } }}

#### COMMON COMMANDS ####
@_reset_flavour:
	-rm ./config/current_flavour/* 2> /dev/null
# -rm ./config/deps.* 2> /dev/null

@_config_flavour flavour=FLAVOUR: db-clean-migrations
	echo "Using flavour '{{flavour}}' with env '$MIX_ENV' with vars from ./config/$ENV_ENV/.env"
	mkdir -p ./config/prod/ 
	mkdir -p ./config/dev/
	test -f .env || just _config_flavour_env_init {{flavour}} config config
	echo "FLAVOUR=$flavour" >> config/$ENV_ENV/.env
	-rm .env 2> /dev/null
	ln -sf ./config/$ENV_ENV/.env ./.env 
# test -f ./flavours/{{flavour}}/config/$ENV_ENV/.env || just _config_flavour_env_init {{flavour}} flavours/{{flavour}}/config flavours/{{flavour}}/config || just _config_flavour_env_init {{flavour}} flavours/classic/config flavours/{{flavour}}/config

@_config_flavour_env_init flavour from to:
	-cat {{from}}/templates/public.env {{from}}/templates/not_secret.env > {{to}}/$ENV_ENV/.env && echo "MIX_ENV=$MIX_ENV" >> {{to}}/$ENV_ENV/.env 

@_flavour_install select_flavour *args='':
	{{ if path_exists("extensions/"+select_flavour)=="true" { "chmod +x extensions/"+select_flavour+"/install.sh && ./extensions/"+select_flavour+"/install.sh "+args } else {"chmod +x deps/"+select_flavour+"/install.sh && ./deps/"+select_flavour+"/install.sh "+args } }}
	just prepare-flavour-theme {{select_flavour}}

# Copy flavours' lib templates into lib/ (default: the current flavour): only the "Processing templates for lib/" step of a flavour install, for when just the templates changed. The flavours a flavour installs first (`run_installers` in its install.sh) go before it, as in the install. Prompts with a diff for each file that differs; `AUTO_YES=true just update-flavour-templates` overwrites without asking. Writes the generated files in lib/bonfire/ (gitignored), not config, migrations or dependencies.
update-flavour-templates *flavours=FLAVOUR:
	bash -c 'source extensions/ember/functions.sh; copied=" "; templates() { local f d; for f in "$@"; do case "$copied" in *" $f "*) continue;; esac; copied="$copied$f "; d=extensions/$f; [ -d "$d" ] || d=deps/$f; [ -f "$d/install.sh" ] && templates $(sed -n "s/^run_installers \(.*\) || exit 1/\1/p" "$d/install.sh"); copy_dir_with_prompt "$d/priv/templates/lib/" lib/; done; }; templates {{flavours}}'

# Copy only the active flavour's adapted DaisyUI theme definitions into the build.
# Flavours without their own theme intentionally produce an empty file and use Bonfire's light/dark themes.
@prepare-flavour-theme flavour=FLAVOUR:
	sh prepare-flavour-theme.sh "{{flavour}}"
#{{ if CI == "true" { "MIX_ENV=dev just deps-get && MIX_ENV=dev just mix "+select_flavour+".install --yes" } else { "MIX_ENV=dev just deps-get && MIX_ENV=dev just mix "+select_flavour+".install" } }}
# NOTE: using dev env as workaround for issue with Igniter in prod: Igniter would have produced invalid syntax. ** (Mix.Error) Unknown dependency :assert_value given to :import_deps in the formatter configuration. Make sure the dependency is listed in your mix.exs for environment :prod and you have run "mix deps.get")

flavour_make_symlinks flavour=FLAVOUR:
	just _ln-from-dep {{flavour}} config/ "*" config/
	just _ln-from-dep ember config/ "*" config/
	mkdir -p config/current_flavour
	cd config/current_flavour && (test -d ../../extensions/{{flavour}}/assets && ln -sf ../../extensions/{{flavour}}/assets) || (test -d ../../deps/{{flavour}}/assets && ln -sf ../../deps/{{flavour}}/assets) || (mkdir -p assets/hooks && echo "No assets dir found for {{flavour}}, created empty placeholder")
	just _ln-dep-defs {{flavour}}

# _configs-cp flavour=FLAVOUR:
# 	just _cp-from-dep ember config/ "*" config/
# 	just _cp-dep-defs {{flavour}}

_ln-dep-defs flavour=FLAVOUR:
	just _ln-from-dep ember "" "deps.*" config/ 
	mkdir -p config/current_flavour
	just _ln-from-dep {{flavour}} "" "deps.*" config/current_flavour ../..

# _cp-dep-defs flavour=FLAVOUR:
# 	just _cp-from-dep ember "" "deps.*" config/ 
# 	mkdir -p config/current_flavour
# 	just _cp-from-dep {{flavour}} "" "deps.*" config/current_flavour ../..

_ln-from-dep dep source_dir="" source_wildcard="*" target_dir="config/" cwd_rel_to_target="..":
	cd {{target_dir}} && (find {{cwd_rel_to_target}}/extensions/{{dep}}/{{source_dir}} -maxdepth 1 -type f -name "{{source_wildcard}}" -exec ln -sfn {} ./ \; || find {{cwd_rel_to_target}}/deps/{{dep}}/{{source_dir}} -maxdepth 1 -type f -name "{{source_wildcard}}" -exec ln -sfn {} ./ \; || echo "Could not symlink from the {{dep}} dep") && ls -la ./

# _cp-from-dep dep source_dir="" source_wildcard="*" target_dir="config/" cwd_rel_to_target="..":
# 	cd {{target_dir}} && (cp -r {{cwd_rel_to_target}}/extensions/{{dep}}/{{source_dir}}/{{source_wildcard}} ./ || cp -r {{cwd_rel_to_target}}/deps/{{dep}}/{{source_dir}}/{{source_wildcard}} ./ || echo "Could not copy from the {{dep}} dep") && ls -la ./

config_follow_symlinks:
	just cp_symlinks config

cp_symlinks dir:
	#!/usr/bin/env bash
	set -euxo pipefail
	# Function to process symbolic links in a directory
	process_links() {
		local dir="$1"
		cd "$dir" || return

		# Find symbolic links in the current directory
		find . -maxdepth 1 -type l | while read -r link; do
			target=$(readlink "$link")
			rm "$link"
			cp -r "$target" "$link" || echo "Source file may not exist: $target"
		done

		# Recursively process subdirectories
		find . -maxdepth 1 -type d ! -name '.' | while read -r subdir; do
			echo "Processing subdirectory: $subdir"
			process_links "$(realpath "$subdir")"
			cd "$dir"
		done

		# List all files in the directory after processing
		ls -la .
	}

	# Start processing from the given directory
	process_links "$(realpath "{{dir}}")"


#	mkdir -p config
#	touch ./flavours/$flavour/config/current_flavour/deps.path
#	cd config && ln -sfn ../flavours/classic/config/* ./ && ln -sfn ../flavours/$flavour/config/* ./
@_pre-setup flavour=FLAVOUR:
	touch ./config/deps.path
	mkdir -p data
	mkdir -p data/uploads/
	mkdir -p data/search/dev
	mkdir -p priv/static/data
	mkdir -p extensions/
	mkdir -p forks/
	touch .erlang.cookie && chmod 644 .erlang.cookie

@_pre_init: _assets-ln
	echo "Using $MIX_ENV env, with flavour: $FLAVOUR"
	mkdir -p data
	mkdir -p ./priv/repo/
	mkdir -p priv/static/public
# @just mix bonfire.gen_tailwind_sources || echo "WARNING: Could not regenerate Tailwind @source list. Run 'just mix bonfire.gen_tailwind_sources' manually."
# rm -rf ./data/config
# cd data && ln -sf ../config
# -cp -rf $FLAVOUR_PATH/repo/* ./priv/repo/
# ulimit -n 524288

# Install the system packages from deps-debian.sh, plus any `extra` ones. With a `cache_dir`, the downloaded .deb files are copied in from it first and back to it after, so a cache of that dir (eg. in CI) saves downloading them again from a slow mirror: apt only fetches the packages whose version changed.
deps-system cache_dir='' *extra:
	#!/usr/bin/env bash
	set -euo pipefail
	SUDO=$([ "$(id -u)" != "0" ] && command -v sudo >/dev/null 2>&1 && echo sudo || true)
	archives=/var/cache/apt/archives
	if [ -n "{{cache_dir}}" ]; then
		mkdir -p "{{cache_dir}}"
		echo 'APT::Keep-Downloaded-Packages "true"; Binary::apt::APT::Keep-Downloaded-Packages "true";' | $SUDO tee /etc/apt/apt.conf.d/99keep-debs > /dev/null
		$SUDO rm -f /etc/apt/apt.conf.d/docker-clean
		$SUDO find "{{cache_dir}}" -maxdepth 1 -name '*.deb' -exec cp -t "$archives" {} +
		echo "Restored $(find "{{cache_dir}}" -maxdepth 1 -name '*.deb' | wc -l) cached .deb files"
	fi
	sh ./deps-debian.sh
	if [ -n "{{extra}}" ]; then $SUDO apt-get install -q -y {{extra}}; fi
	if [ -n "{{cache_dir}}" ]; then
		# drop the .deb files the mirror no longer has (superseded versions), so the cache doesn't grow with every update
		$SUDO apt-get autoclean -q
		rm -f "{{cache_dir}}"/*.deb
		find "$archives" -maxdepth 1 -name '*.deb' -exec cp -t "{{cache_dir}}" {} +
		echo "Saved $(find "{{cache_dir}}" -maxdepth 1 -name '*.deb' | wc -l) .deb files to {{cache_dir}}"
	fi

pre-setup-dev:
	just build
	just deps-clean-data
	just deps-clean-api
	just deps-clean-unused
	WITH_GIT_DEPS=0 just mix deps.get
	just _clone_flavour_apps
	just flavour_make_symlinks {{FLAVOUR}}
	just deps-fetch-only

setup-dev: pre-setup-dev
	just _flavour_install {{FLAVOUR}}
	just _deps-post-get

extension-post-install:
	just localise-sync
	just _ext-migrations-copy

_clone_flavour_apps:
	just _clone_extension ember
	just _clone_extension {{FLAVOUR}}

# the clone (new or existing) is checked out at the commit mix.lock pins for it, when it pins one, so the config/ and migrations taken from it match the dep that gets compiled, rather than whatever its default branch holds. A checkout that git refuses (eg. conflicting local changes) only warns, and nothing local is discarded
_clone_extension name:
	test -d extensions/{{name}} || (mkdir -p extensions && git clone https://github.com/bonfire-networks/{{name}} extensions/{{name}} || echo "Could not clone the {{name}} extension")
	ref=$(grep -o '"{{name}}": {:git, "[^"]*", "[0-9a-f]\{40\}"' mix.lock | grep -o '[0-9a-f]\{40\}'); [ -z "$ref" ] || [ ! -d extensions/{{name}} ] || ( (git -C extensions/{{name}} cat-file -e "$ref^{commit}" 2>/dev/null || git -C extensions/{{name}} fetch -q origin) && git -C extensions/{{name}} checkout -q "$ref" ) || echo "Could not check out extensions/{{name}} at the mix.lock commit $ref, so it stays as it is"

# Prints `file` from the flavour repo `name`, as of the bonfire-app commit `head`: at the commit that commit's mix.lock pins for it, or at the repo's default branch when it pins none. Clones the repo into extensions/ when it is missing; an existing clone is only fetched from, and its checkout stays as it is. Fails when the file is not there.
_flavour-file name file head='HEAD':
	#!/usr/bin/env bash
	set -eo pipefail
	dir=extensions/{{name}}
	[ -d "$dir" ] || just _clone_extension {{name}} >&2
	ref=$(git show "{{head}}:mix.lock" | grep -o '"{{name}}": {:git, "[^"]*", "[0-9a-f]\{40\}"' | grep -o '[0-9a-f]\{40\}' || true)
	[ -n "$ref" ] || ref=$(git -C "$dir" ls-remote origin HEAD | cut -f1)
	git -C "$dir" cat-file -e "$ref^{commit}" 2>/dev/null || git -C "$dir" fetch -q origin "$ref" >&2
	git -C "$dir" show "$ref:{{file}}"

# Prints which of `flavours` a mix.lock change between the bonfire-app commits `base` and `head` can affect, separated by spaces (CI passes the release list from .github/workflows/flavours.yaml). A flavour is picked when any of these is true:
# - its own pin in mix.lock changed
# - the pin of one of its parents changed: a flavour named in its deps.git, or a parent of that one. Ember is left out, as every flavour has it.
# - a dep that its deps.git or deps.hex lists, and the CI_FLAVOUR's don't, changed
# - mix.lock pins no commit for it (eg. open_science and bovenjan), and its repo's default branch got commits between the commit dates of `base` and `head`. This is a date window: an unrelated push can pick the flavour up, and a push made long after its commit misses it.
# When no flavour is picked, prints CI_FLAVOUR. A change to ember or to a dep that all flavours share is left to that run.
# The reasons go to stderr. Example: `just flavours-affected HEAD^ HEAD social community coordination`
flavours-affected base head='HEAD' *flavours:
	#!/usr/bin/env bash
	set -eo pipefail
	flavours=({{flavours}})
	known=" {{CI_FLAVOUR}} ${flavours[*]} "
	tmp=$(mktemp -d)
	trap 'rm -rf "$tmp"' EXIT
	changed=" $(git diff "{{base}}" "{{head}}" -- mix.lock | sed -n 's/^[-+]  "\([a-z0-9_]*\)":.*/\1/p' | sort -u | tr '\n' ' ') "
	echo "Changed in mix.lock:$changed" >&2
	lock=$(git show "{{head}}:mix.lock")
	since=$(git log -1 --format=%cI "{{base}}")
	until=$(git log -1 --format=%cI "{{head}}")
	dep_names() {
		[ -f "$tmp/$1" ] || { just _flavour-file "$1" deps.git "{{head}}"; just _flavour-file "$1" deps.hex "{{head}}" 2>/dev/null || true; } | sed -n 's/^\([a-z0-9_]*\) *=.*/\1/p' | sort -u > "$tmp/$1"
		cat "$tmp/$1"
	}
	parents() {
		local p
		for p in $(dep_names "$1"); do
			case "$known" in *" $p "*) ;; *) continue ;; esac
			case " $seen " in *" $p "*) continue ;; esac
			seen="$seen $p"
			echo "$p"
			parents "$p"
		done
	}
	default_deps=" $(dep_names {{CI_FLAVOUR}} | tr '\n' ' ') "
	picked=()
	for f in "${flavours[@]}"; do
		reasons=""
		case "$changed" in *" $f "*) reasons="$reasons own pin;" ;; esac
		seen="$f"
		for p in $(parents "$f"); do
			case "$changed" in *" $p "*) reasons="$reasons parent $p;" ;; esac
		done
		for d in $(dep_names "$f"); do
			case "$default_deps" in *" $d "*) continue ;; esac
			case "$known" in *" $d "*) continue ;; esac
			case "$changed" in *" $d "*) reasons="$reasons dep $d;" ;; esac
		done
		if ! grep -q "^  \"$f\": {:git" <<< "$lock"; then
			head_ref=$(git -C "extensions/$f" ls-remote origin HEAD | cut -f1)
			git -C "extensions/$f" cat-file -e "$head_ref^{commit}" 2>/dev/null || git -C "extensions/$f" fetch -q origin "$head_ref" >&2
			[ -z "$(git -C "extensions/$f" log -1 --format=%h --since="$since" --until="$until" "$head_ref")" ] || reasons="$reasons repo commits since {{base}};"
		fi
		if [ -n "$reasons" ]; then
			picked+=("$f")
			echo "$f:$reasons" >&2
		fi
	done
	[ ${#picked[@]} -gt 0 ] || { picked=({{CI_FLAVOUR}}); echo "{{CI_FLAVOUR}}: fallback, no flavour picked" >&2; }
	echo "${picked[*]}"

_ext-migrations-copy:
	MIX_OS_DEPS_COMPILE_PARTITION_COUNT=1 just compile
	just db-clean-migrations
	just cmd mix bonfire.extension.copy_migrations --force

# Copy each top-level extension's config file into config/. Self-bootstraps: the task needs the app compiled to run, but an extension missing its config raises at compile time, BONFIRE_SKIP_REQUIRE_CONFIG=1 defers that guard (it crosses into the per-dep compile subprocesses, which a process flag can't)
copy-configs *args="--force":
	BONFIRE_SKIP_REQUIRE_CONFIG=1 just mix bonfire.install.copy_configs {{args}}

# FIXME: how should we know if user wants to use a prebuilt image or build their own? 
setup-prod:
	{{ if WITH_DOCKER != "no" { "just rel-docker-compose pull || echo Oops, could not download the Docker images!" } else { "just setup-prod-build" } }}

setup-prod-build:
	just build
	just _clone_flavour_apps
	just flavour_make_symlinks {{FLAVOUR}}
	just deps-fetch --only prod
	just _deps-post-get 
	just _flavour_install {{FLAVOUR}}

# Prepare environment and dependencies
prepare:
	just _pre-setup $FLAVOUR
	just build

# Run the app in development
@dev *args='':
	HOSTNAME=localhost PUBLIC_PORT=$SERVER_PORT just _dev {{args}}

_dev *args='':
	MIX_ENV=dev just dev-run "db search" {{args}}

# `host:port` of the local reference RMS provider (rms_fasp, `FASP_LIVE_URL`): the SSRF check refuses a private or loopback address unless it is allowed
FASP_LIVE_HOSTPORT := replace_regex(replace_regex(env_var_or_default('FASP_LIVE_URL', 'http://localhost:3000'), '^[a-z]+://', ''), '/.*$', '')

# Runs `cmd` (a shell command line, run with `eval`, not `exec`, so what follows it still runs) with the local reference RMS provider (rms_fasp) ready, for the instance whose client base URL is `base_url` (what it registers at the provider: the instance's own base URL, then `/fasp/client`). Only when `FASP_LIVE_RUNNER` is the default one, the clone's `bin/local run`; with another runner (debug_fasp's tests) it just runs `cmd`. Steps: if the provider does not answer `/up`, `bin/local start` brings up garage, imgproxy and the server and waits for `/up` (it fails with a message after `RMS_LOCAL_UP_TIMEOUT` seconds, 120 by default); then the provider's row of `base_url` (with its storage requests) is removed, as it refuses a second registration of one (422). Only that row: other instances registered at the provider keep theirs. A peer of this instance that is still registered here then fails with "does not recognise this instance": remove it in the FASP admin page and register again. When this recipe started the provider, an EXIT trap runs `bin/local stop` when `cmd` ends (after an interactive iex exits too, and when `cmd` fails), which stops only what `start` recorded. A provider that was already running is left alone. The caller puts the environment of the instance (`SSRF_ALLOW_HOSTS`, `SERVER_IP`) in `cmd`.
_with-fasp-provider base_url cmd:
	#!/usr/bin/env bash
	set -euo pipefail
	if [ "$FASP_LIVE_RUNNER" = "$RMS_FASP_DIR/bin/local run" ]; then
		# asked locally (`bin/local up`), not through `FASP_LIVE_URL`: for the tunnel recipe that is the tunnel's URL, which is not open yet
		if ! "$RMS_FASP_DIR/bin/local" up; then
			echo "rms_fasp does not answer on localhost:3000: starting it (bin/local start)"
			trap '"$RMS_FASP_DIR/bin/local" stop' EXIT
			"$RMS_FASP_DIR/bin/local" start
		else
			# one that is running for another domain (`RMS_LOCAL_DOMAIN`, `RMS_LOCAL_SCHEME`) is not reused: the message names its base URL, and the recipe stops
			"$RMS_FASP_DIR/bin/local" check-domain
		fi
		"$RMS_FASP_DIR/bin/local" remove-servers "{{base_url}}" > /dev/null
	fi
	eval '{{cmd}}'

# Run the app in development against the local reference RMS provider (rms_fasp, `FASP_LIVE_URL`, in the clone `RMS_FASP_DIR`, started by `bin/local start` when it is not running, and stopped again then), as `just dev` does (`http://localhost:$SERVER_PORT`, so the provider can only fetch from this machine): see `_with-fasp-provider` for what it starts, checks and removes. Allows the provider's address through the SSRF check, and listens on IPv6 too (a Ruby provider resolves `localhost` to ::1 first). In the iex that opens, register and enable `rms`: `Bonfire.Fasp.Client.add_provider_with_capability(System.get_env("FASP_LIVE_URL"), "rms", skip_boundary_check: true)`
dev-fasp *args='':
	just _with-fasp-provider "http://localhost:${SERVER_PORT:-4000}/fasp/client" 'SSRF_ALLOW_HOSTS="{{FASP_LIVE_HOSTPORT}}" SERVER_IP=:: just dev {{args}}'

# `dev-fasp`, as a federated instance behind a bore tunnel (`dev-federate-tunnel`), with rms_fasp behind a second one, so a remote server in secure mode (eg. scholar.social, which answers an unsigned fetch with 401) can fetch the key that rms_fasp's signed fetch names. Bonfire's base URL is the tunnel's, `https://<bore_port>.<BORE_SERVER>`, the one `_with-bore-tunnel` sets as HOSTNAME with PUBLIC_PORT=443. rms_fasp's is `https://<fasp_bore_port>.<BORE_SERVER>` (`fasp_bore_port` defaults to `bore_port` + 1): it runs with `RMS_LOCAL_DOMAIN` set to that host (`bin/local start` in the clone, which refuses to reuse a running rms_fasp of another domain and says so), and `FASP_LIVE_URL` is that URL, so registering from the iex of `dev-fasp` goes through the tunnel. Both hosts are public (the SSRF check only refuses private and loopback addresses; `1.dev.bonfire.cafe` resolves to a public one), so the tunnel URL needs no `SSRF_ALLOW_HOSTS`; `localhost:3000` is allowed too, so the provider can also be added as `http://localhost:3000` (its host-meta still names the tunnel's base URL, so later calls go through the tunnel). No `SERVER_IP`. Two bore tunnels to the public bore server (`BORE_SERVER`) are opened and expose the instance and rms_fasp to the internet while it runs; Mayel starts it. What else it starts (as `dev-federate-tunnel`): `services`, and the dev server with FEDERATE=yes, HOT_CODE_RELOAD=0 and PHX_SERVER=yes. It does not run `just dep-clean bonfire` (`dev-federate` does). The base URL changes with the tunnels, so an earlier registration under `localhost` is another row.
dev-fasp-federate-tunnel bore_port="1" fasp_bore_port="":
	#!/usr/bin/env bash
	set -euo pipefail
	fasp_port="{{fasp_bore_port}}"
	[ -n "$fasp_port" ] || fasp_port=$(( {{bore_port}} + 1 ))
	fasp_host="${fasp_port}.{{BORE_SERVER}}"
	export RMS_LOCAL_DOMAIN="$fasp_host" RMS_LOCAL_SCHEME=https FASP_LIVE_URL="https://$fasp_host"
	( trap '' INT; just tunnel-bore "$fasp_port" 3000 ) &
	tunnel_pid=$!
	trap 'kill $tunnel_pid 2>/dev/null' EXIT
	just _with-fasp-provider "https://{{bore_port}}.{{BORE_SERVER}}/fasp/client" 'SSRF_ALLOW_HOSTS="localhost:3000" just dev-federate-tunnel {{bore_port}}'

@dev-extra:
	iex --sname extra --cookie $RELEASE_COOKIE --remsh localenv@127.0.0.1

dev-run services="db search" *args='': 
	@just init "{{services}}"
	{{ if WITH_DOCKER == "total" { "just dev-docker $args" } else { "iex --name localenv@127.0.0.1 --cookie $RELEASE_COOKIE -S mix phx.server $args" } }}
# TODO: pass args to docker as well

@dev-remote: init
	{{ if WITH_DOCKER == "total" { "just dev-docker -e WITH_CLONES=0" } else { "WITH_CLONES=0 iex -S mix phx.server" } }}

@dev-app: init
	cd rel/app/macos && ./run.sh

dev-search: 
	just dev-run search

dev-graph:
	just dev-run graph

dev-proxy: 
	just dev-profile proxy

dev-proxy-iex:
	just dev-profile-iex proxy

dev-profile profile: docker-stop-web
	just docker-compose --profile $profile up -d
	docker logs bonfire_web -f

dev-profile-iex profile:
	just docker-compose --profile $profile exec web iex --sname extra --remsh localenv@127.0.0.1

dev-federate:
	just dep-clean bonfire
	FEDERATE=yes HOT_CODE_RELOAD=0 HOSTNAME=`just local-tunnel-hostname` PUBLIC_PORT=443 just _dev

# Run the app in development behind a bore tunnel (`dev-federate-tunnel`), with the ActivityPub Fuzzer (https://github.com/berkmancenter/activitypub-fuzzer, in the clone `AP_FUZZER_DIR`) behind a second one, aimed at the inbox of the local user `username`. The fuzzer sends `Create` activities in the shapes that real fediverse software was seen to use: open its address (printed at the start) to choose what it sends. `fuzz_bore_port` defaults to `bore_port` + 1. The clone needs `npm i`, and a snapshot from https://observatory.cyber.harvard.edu/snapshots/ saved as `observatory.db`. What Bonfire receives is recorded (`AP_CAPTURE_JSON`) in a new folder, printed too. Both hosts are public while it runs, and the fuzzer's page has no login. It writes to the dev database
dev-fuzz-federate-tunnel username bore_port="1" fuzz_bore_port="":
	#!/usr/bin/env bash
	set -euo pipefail
	fuzz_port="{{fuzz_bore_port}}"
	[ -n "$fuzz_port" ] || fuzz_port=$(( {{bore_port}} + 1 ))
	fuzz_host="${fuzz_port}.{{BORE_SERVER}}"
	stop() { echo "$1" >&2; exit 1; }
	[ -d "$AP_FUZZER_DIR" ] || stop "No folder $AP_FUZZER_DIR: clone https://github.com/berkmancenter/activitypub-fuzzer there, or set AP_FUZZER_DIR"
	# the fuzzer itself doesn't check: SQLite would create an empty file, and every page would fail
	[ -s "$AP_FUZZER_DIR/observatory.db" ] || stop "No snapshot: download one from https://observatory.cyber.harvard.edu/snapshots/ and save it as $AP_FUZZER_DIR/observatory.db"
	[ -d "$AP_FUZZER_DIR/node_modules" ] || stop "Run 'npm i' in $AP_FUZZER_DIR first"
	# the fuzzer keeps its actor, with its address, in fuzzer.db
	if [ -s "$AP_FUZZER_DIR/fuzzer.db" ] && ! sqlite3 -readonly "$AP_FUZZER_DIR/fuzzer.db" 'select actor from accounts' | grep -qF "https://$fuzz_host/"; then
		stop "$AP_FUZZER_DIR/fuzzer.db was made for another host than $fuzz_host: delete it, or use the fuzz_bore_port it was made with"
	fi
	export AP_CAPTURE_JSON=$(mktemp -d /tmp/bonfire-fuzz-capture.XXXXXX)
	pids=""
	trap 'kill $pids 2>/dev/null || true' EXIT
	( trap '' INT; exec just tunnel-bore "$fuzz_port" 3000 ) &
	pids="$pids $!"
	( trap '' INT; cd "$AP_FUZZER_DIR"; DOMAIN="$fuzz_host" PORT=3000 ACCOUNT=fuzz DEFAULT_TARGET_ENDPOINT="https://{{bore_port}}.{{BORE_SERVER}}${AP_BASE_PATH:-/pub}/actors/{{username}}/inbox" exec node server.js ) &
	pids="$pids $!"
	echo "Fuzzer: https://$fuzz_host (public, no login). Received documents are recorded in $AP_CAPTURE_JSON"
	just dev-federate-tunnel {{bore_port}}

# Run two federated dev instances (for testing federation locally without tunnels)
dev-federate-dance: services
	TEST_INSTANCE=yes just dev-federate

# Run a federated dev instance with a bore tunnel
dev-federate-tunnel bore_port="1": (_with-federate-tunneled bore_port)

# Run two federated dev instances with bore tunnels
dev-federate-tunnel-dance bore_port1="1" bore_port2="2": (_with-federate-tunneled bore_port1 bore_port2 "dance")

dev-federate-dance-tunnel bore_port1="1" bore_port2="2": (dev-federate-tunnel-dance bore_port1 bore_port2)

# Obtain an OAuth token for E2E tests and print shell export lines.
# Usage: eval $(just oauth-token) — requires E2E_LOGIN, E2E_PASSWORD in env.
# If E2E_CLIENT_ID and E2E_CLIENT_SECRET are already set, registration is skipped (client reuse).
oauth-token client_jsonld_file="extensions/bonfire_ui_common/assets/static/tauri/client.jsonld":
	#!/usr/bin/env bash
	set -e
	E2E_APP_URL="${E2E_APP_URL:-http://${HOSTNAME:-localhost}:${PUBLIC_PORT:-4000}}"
	BASE_URL="$E2E_APP_URL"
	if ! curl -sf -o /dev/null "$BASE_URL"; then
	  echo "Error: dev server not reachable at $BASE_URL — run 'just dev' first" >&2
	  exit 1
	fi
	if [ -n "$E2E_CLIENT_ID" ] && [ -n "$E2E_CLIENT_SECRET" ]; then
	  CLIENT_ID="$E2E_CLIENT_ID"
	  CLIENT_SECRET="$E2E_CLIENT_SECRET"
	else
	  REG=$(jq '{redirect_uris:[.redirectURI],client_name:.name,grant_types:["password"],scope:"openid profile email"}' "{{client_jsonld_file}}" \
	    | curl -sf -X POST "$BASE_URL/openid/register" -H "Content-Type: application/json" -d @-)
	  CLIENT_ID=$(echo "$REG"     | jq -r .client_id)
	  CLIENT_SECRET=$(echo "$REG" | jq -r .client_secret)
	fi
	TOK=$(curl -sf -X POST "$BASE_URL/oauth/token" \
	  -d "grant_type=password&client_id=${CLIENT_ID}&client_secret=${CLIENT_SECRET}&username=${E2E_LOGIN}&password=${E2E_PASSWORD}&scope=openid")
	ACCESS_TOKEN=$(echo "$TOK" | jq -r .access_token)
	# Resolve actor URL via webfinger (canonical AP actor href)
	ACTOR_ID=$(curl -sf "$BASE_URL/.well-known/webfinger?resource=acct:${E2E_LOGIN}" \
	  | jq -r '.links[] | select(.rel=="self" and .type=="application/activity+json") | .href' \
	  | head -1)
	# Fetch OAuth endpoints from discovery document
	DISCOVERY=$(curl -sf "$BASE_URL/.well-known/openid-configuration" || echo '{}')
	TOKEN_ENDPOINT=$(echo "$DISCOVERY" | jq -r '.token_endpoint // empty')
	AUTH_ENDPOINT=$(echo "$DISCOVERY"  | jq -r '.authorization_endpoint // empty')
	[ -z "$TOKEN_ENDPOINT" ] && TOKEN_ENDPOINT="$BASE_URL/oauth/token"
	[ -z "$AUTH_ENDPOINT"  ] && AUTH_ENDPOINT="$BASE_URL/oauth/authorize"
	echo "export E2E_APP_URL='$E2E_APP_URL'"
	echo "export E2E_CLIENT_ID='$CLIENT_ID'"
	echo "export E2E_CLIENT_SECRET='$CLIENT_SECRET'"
	echo "export E2E_ACCESS_TOKEN='$ACCESS_TOKEN'"
	echo "export E2E_ACTOR_ID='$ACTOR_ID'"
	echo "export E2E_TOKEN_ENDPOINT='$TOKEN_ENDPOINT'"
	echo "export E2E_AUTH_ENDPOINT='$AUTH_ENDPOINT'"

# ── Tauri iOS ──────────────────────────────────────────────────────────────────────────────────
# Prerequisites: Xcode + `rustup target add aarch64-apple-ios aarch64-apple-ios-sim`
# + `cargo install tauri-cli --version "^2.11" --locked`.
# Running on a physical iPhone additionally needs a development team: sign into
# Xcode (Settings → Accounts) with your Apple ID, then export
# TAURI_APPLE_DEVELOPMENT_TEAM=<team id> (find it with: just tauri-ios-teams)

# Build the shell assets and start its Vite dev server if not already up.
# Replaces tauri.conf.json's beforeDevCommand for mobile: the chat-client build can
# exceed the tauri CLI's 180s dev-server wait, so we build + serve before launching.
_tauri-shell-server:
	#!/usr/bin/env bash
	set -e
	up() { curl -sf -o /dev/null http://localhost:1430/pick-instance.html; }
	if ! up; then
	  cd extensions/bonfire_ui_common/assets/static/tauri
	  # Login + instance shell only need CSS + the vendored OAuth module
	  # (assets/auth/, committed). The chat client (build:js) is NOT needed here —
	  # iOS has no chat tab and login no longer imports its dist; run `yarn build:js`
	  # separately if doing chat-tab dev on desktop/Android.
	  yarn install && yarn build:css
	  (yarn vite >/tmp/tauri-vite.log 2>&1 &)
	  until up; do sleep 0.5; done
	fi
	echo "tauri shell dev server up on :1430"

# Run the iOS app in a simulator (pass a name from `xcrun simctl list devices available`)
tauri-ios-sim sim="iPhone 16 Pro": _tauri-shell-server
	cargo tauri ios dev "{{sim}}" --config '{"build":{"beforeDevCommand":""}}'

# Run the iOS app on a plugged-in iPhone. --host exposes the Vite dev shell on the LAN.
# Note: OAuth login against a real instance only works with the registered tauri://localhost
# origin, i.e. in built apps — in dev mode the shell origin is the LAN IP, so test login
# against a local dev server or use `just tauri-ios-build` + install via Xcode.
tauri-ios-dev:
	cargo tauri ios dev --host --force-ip-prompt

# Build the iOS app (IPA, requires signing set up)
tauri-ios-build *args="":
	cargo tauri ios build {{args}}

# List Apple development team IDs available in your local signing identities
tauri-ios-teams:
	security find-identity -v -p codesigning

# ── Tauri E2E env vars (set in your .env) ──────────────────────────────────────────────────────
#
# All commands require OAuth credentials for the relevant actors.
# Naming: E2E_{server}_{actor}_{field} where server = S1/S2, actor = ALICE/BOB/CHARLIE.
#
# Always required:
#   E2E_S1_ALICE_LOGIN      username for actor alice on server 1 (fallback: E2E_LOGIN)
#   E2E_S1_ALICE_PASSWORD   password for actor alice on server 1 (fallback: E2E_PASSWORD)
#
# For test-tauri-e2e-federated (needs s1_alice + s2_charlie only):
#   E2E_S2_CHARLIE_LOGIN    username for actor charlie on server 2 (fallback: E2E_LOGIN_B, then E2E_LOGIN)
#   E2E_S2_CHARLIE_PASSWORD password for actor charlie on server 2 (fallback: E2E_PASSWORD_B, then E2E_PASSWORD)
#
# For test-tauri-e2e-federated-co-device (needs s1_alice + s1_alice_d2 + s2_charlie):
#   E2E_S1_ALICE_LOGIN / PASSWORD  (same alice account — d1 and d2 share credentials)
#   E2E_S2_CHARLIE_LOGIN / PASSWORD
#
# Server 2 (port 4002) is started automatically when with_s2_charlie=true via TEST_INSTANCE=yes.
# ────────────────────────────────────────────────────────────────────────────────────────────────

test-tauri-e2e-all grep="" exclude_grep="'@proposal'" *pw_flags="": services
	just _test-tauri-e2e "{{grep}}" "true" "true" "true" "{{pw_flags}}" "{{exclude_grep}}"

# Run single-device Tauri e2e tests. Requires: E2E_S1_ALICE_LOGIN/PASSWORD (or E2E_LOGIN/PASSWORD).
# @proposal tests are skipped by default. To include them: pass exclude_grep=''
# Pass extra Playwright flags after grep, e.g.: just test-tauri-e2e-single @single-device --last-failed
# Override the Playwright filter (positional): just test-tauri-e2e-single "my test name"
test-tauri-e2e-single grep="@single-device(?!-)" exclude_grep="'@proposal'" *pw_flags="": services
	just _test-tauri-e2e "{{grep}}" "false" "false" "false" "{{pw_flags}}" "{{exclude_grep}}"

# Run co-device Tauri e2e tests: 1 server, 2 clients, same actor (s1_alice_d1 + s1_alice_d2).
# Set E2E_S1_ALICE_LOGIN and E2E_S1_ALICE_PASSWORD in your .env.
# Override the Playwright filter (positional): just test-tauri-e2e-co-device "my test name"
test-tauri-e2e-co-device grep="@co-device(?!-)" exclude_grep="'@proposal'" *pw_flags="": services
	just _test-tauri-e2e "{{grep}}" "true" "false" "false" "{{pw_flags}}" "{{exclude_grep}}"

# Run federated Tauri e2e tests: 2 servers, 3 clients (s1_alice_d1 + s1_bob_d1 + s2_charlie_d1).
# Set E2E_S1_ALICE_LOGIN/PASSWORD, E2E_S1_BOB_LOGIN/PASSWORD, E2E_S2_CHARLIE_LOGIN/PASSWORD in your .env.
# Override the Playwright filter (positional): just test-tauri-e2e-federated "staggered commit"
test-tauri-e2e-federated grep="@federated(?!-)" exclude_grep="'@proposal'" *pw_flags="": services
	just _test-tauri-e2e "{{grep}}" "false" "true" "false" "{{pw_flags}}" "{{exclude_grep}}"

# Run 3-crowd federated Tauri e2e tests: 2 servers, 3 actors (s1_alice_d1 + s1_bob_d1 + s2_charlie_d1).
# Set E2E_S1_ALICE_LOGIN/PASSWORD, E2E_S1_BOB_LOGIN/PASSWORD, E2E_S2_CHARLIE_LOGIN/PASSWORD in your .env.
# Override the Playwright filter (positional): just test-tauri-e2e-federated-3crowd "staggered commit"
test-tauri-e2e-federated-3crowd grep="@federated-3crowd" exclude_grep="'@proposal'" *pw_flags="": services
	just _test-tauri-e2e "{{grep}}" "false" "true" "true" "{{pw_flags}}" "{{exclude_grep}}"

# Run federated co-device Tauri e2e tests: 2 servers, 3 clients (s1_alice_d1 + s1_alice_d2 + s2_charlie_d1).
# Set E2E_S1_ALICE_LOGIN/PASSWORD and E2E_S2_CHARLIE_LOGIN/PASSWORD in your .env.
# Override the Playwright filter (positional): just test-tauri-e2e-federated-co-device "my test name"
test-tauri-e2e-federated-co-device grep="@federated-co-device(?!-)" exclude_grep="'@proposal'" *pw_flags="": services
	just _test-tauri-e2e "{{grep}}" "true" "true" "false" "{{pw_flags}}" "{{exclude_grep}}"

# Internal: start servers, obtain tokens, launch Tauri instances, run Playwright.
# Naming: server{N}_{actor}_{deviceN} — socket 1=s1_alice_d1, 2=s1_alice_d2, 3=s2_charlie_d1, 4=s1_bob_d1
# with_s1_alice2=true  → s1_alice_d2 (same actor as alice, socket 2)
# with_s2_charlie=true → s2_charlie_d1 (server 2, socket 3)
# with_s1_bob=true     → s1_bob_d1 (2nd actor on server 1, socket 4)
_test-tauri-e2e grep="@single-device(?!-)" with_s1_alice2="false" with_s2_charlie="false" with_s1_bob="false" pw_flags="" exclude_grep="'@proposal'":
	#!/usr/bin/env bash
	set -e
	cleanup() {
	  pkill -f "mix phx.server" 2>/dev/null || true
	  pkill -f "target/debug/Bonfire" 2>/dev/null || true
	  pkill -f "bonfire-e2e-target" 2>/dev/null || true
	  pkill -f "tauri dev" 2>/dev/null || true
	  lsof -ti:1430 | xargs kill -9 2>/dev/null || true
	}
	trap cleanup EXIT INT TERM
	rm -f /tmp/tauri-playwright.sock /tmp/tauri-playwright-2.sock /tmp/tauri-playwright-3.sock /tmp/tauri-playwright-4.sock
	lsof -ti:6275 -ti:6276 -ti:6277 -ti:6278 | xargs kill -9 2>/dev/null || true

	if [ "{{with_s2_charlie}}" = "true" ]; then
	  echo "Starting server 1 (port 4000) + server 2 (port 4002) in one process..."
	  HOT_CODE_RELOAD=0 TEST_INSTANCE=yes FEDERATE=yes DISABLE_LIVE_DEBUGGER=yes ENABLE_RATE_LIMIT=no OBAN_TESTING=inline QUEUE_SIZE_AP_IN=10 QUEUE_SIZE_AP_OUT=10 just mix phx.server &
	else
	  echo "Starting server 1 on port 4000..."
	  HOT_CODE_RELOAD=0 DISABLE_LIVE_DEBUGGER=yes ENABLE_RATE_LIMIT=no OBAN_TESTING=inline just mix phx.server &
	fi

	echo "Waiting for server 1..."
	while ! curl -s -o /dev/null http://localhost:4000; do sleep 1; done
	if [ "{{with_s2_charlie}}" = "true" ]; then
	  echo "Waiting for server 2..."
	  while ! curl -s -o /dev/null http://localhost:4002; do sleep 1; done
	fi

	# Retry oauth-token until the user is seeded (seeder Task runs async after server start).
	# Sets E2E_ACCESS_TOKEN, E2E_ACTOR_ID, E2E_CLIENT_ID, E2E_CLIENT_SECRET in the caller's env.
	# Usage: e2e_token APP_URL LOGIN PASSWORD [CLIENT_ID CLIENT_SECRET]
	e2e_token() {
	  local _url="$1" _login="$2" _pass="$3" _cid="${4:-}" _csec="${5:-}" _n=0 _out _rc
	  while true; do
	    unset E2E_ACTOR_ID E2E_ACCESS_TOKEN
	    _out=$(E2E_APP_URL="$_url" E2E_LOGIN="$_login" E2E_PASSWORD="$_pass" \
	      E2E_CLIENT_ID="$_cid" E2E_CLIENT_SECRET="$_csec" just oauth-token 2>&1) && _rc=0 || _rc=$?
	    if [ "$_rc" -eq 0 ]; then
	      eval "$(printf '%s\n' "$_out" | grep '^export ')"
	    else
	      printf 'oauth-token failed (rc=%s) for %s at %s:\n%s\n' "$_rc" "$_login" "$_url" "$_out" >&2
	    fi
	    if [ -n "${E2E_ACTOR_ID:-}" ] && [ "${E2E_ACCESS_TOKEN:-}" != "null" ]; then
	      return 0
	    fi
	    _n=$((_n + 1))
	    if [ "$_n" -ge 30 ]; then
	      echo "ERROR: timed out waiting for oauth token for $_login at $_url" >&2
	      exit 1
	    fi
	    echo "Waiting for $_login at $_url to be ready... ($_n/30)"
	    sleep 3
	  done
	}

	# Remove all items from an actor's keyPackages AP collection.
	# Works for both server-managed collection URLs (sends Remove per item) and inline arrays (Update to []).
	# Usage: clear_kp_collection <actor_url> <bearer_token>
	clear_kp_collection() {
	  local actor_url="$1" token="$2"
	  local actor_json kp_type coll_url page_url page_json items_line next_url item atype update_body remove_body

	  actor_json=$(curl -sf -H "Authorization: Bearer $token" -H "Accept: application/activity+json" "$actor_url") \
	    || { echo "Warning: could not fetch actor $actor_url" >&2; return 0; }

	  kp_type=$(printf '%s' "$actor_json" | jq -r "(.keyPackages // .[\"mls:keyPackages\"] // null) | type")

	  if [ "$kp_type" = "null" ]; then
	    echo "No keyPackages, nothing to clear"; return 0
	  fi

	  if [ "$kp_type" = "array" ]; then
	    atype=$(printf '%s' "$actor_json" | jq -r ".type // \"Person\"")
	    update_body=$(jq -n --arg aid "$actor_url" --arg t "$atype" "{\"@context\":\"https://www.w3.org/ns/activitystreams\",\"type\":\"Update\",\"actor\":\$aid,\"to\":[\"https://www.w3.org/ns/activitystreams#Public\"],\"object\":{\"id\":\$aid,\"type\":\$t,\"keyPackages\":[]}}")
	    curl -sf -X POST "$actor_url/outbox" -H "Authorization: Bearer $token" -H "Content-Type: application/activity+json" -d "$update_body" > /dev/null
	    echo "Cleared inline keyPackages"; return 0
	  fi

	  coll_url=$(printf '%s' "$actor_json" | jq -r "(.keyPackages // .[\"mls:keyPackages\"]) | if type == \"string\" then . elif type == \"object\" then (.id // \"\") else \"\" end")
	  [ -z "$coll_url" ] && { echo "Warning: could not get collection URL for $actor_url" >&2; return 0; }

	  local -a item_urls=()
	  page_url="$coll_url"
	  local -A visited=()
	  while [ -n "$page_url" ] && [ -z "${visited[$page_url]:-}" ]; do
	    visited["$page_url"]=1
	    page_json=$(curl -sf -H "Authorization: Bearer $token" -H "Accept: application/activity+json" "$page_url") || break

	    items_line=$(printf '%s' "$page_json" | jq -r "[.orderedItems // .items // [] | .[] | if type == \"string\" then . else (.id // \"\") end | select(. != \"\")] | .[]")
	    while IFS= read -r item; do
	      [ -n "$item" ] && item_urls+=("$item")
	    done <<< "$items_line"

	    next_url=$(printf '%s' "$page_json" | jq -r "if ((.orderedItems // .items // []) | length) > 0 then (.next // \"\") | if type == \"string\" then . else (.id // \"\") end else (.first // \"\") | if type == \"string\" then . else (.id // \"\") end end")
	    [ "$next_url" = "null" ] && next_url=""
	    page_url="$next_url"
	  done

	  echo "Removing ${#item_urls[@]} keyPackages from $coll_url"
	  for item in "${item_urls[@]}"; do
	    remove_body=$(jq -n --arg aid "$actor_url" --arg obj "$item" --arg tgt "$coll_url" "{\"@context\":\"https://www.w3.org/ns/activitystreams\",\"type\":\"Remove\",\"actor\":\$aid,\"to\":[\"https://www.w3.org/ns/activitystreams#Public\"],\"object\":\$obj,\"target\":\$tgt}")
	    curl -sf -X POST "$actor_url/outbox" -H "Authorization: Bearer $token" -H "Content-Type: application/activity+json" -d "$remove_body" > /dev/null \
	      && echo "  Removed $item" || echo "  Warning: failed to remove $item"
	  done
	}

	# Delete all inbox activities for an actor from the database.
	# Removes AP activities addressed to the given actor (to/cc) so test clients don't waste
	# time re-processing stale MLS messages from previous runs.
	# Usage: clear_inbox <actor_url> <pg_host> <pg_user> <pg_db> [pg_password]
	clear_inbox() {
	  local actor_url="$1" pg_host="$2" pg_user="$3" pg_db="$4" pg_pw="${5:-}"
	  local count
	  count=$(PGPASSWORD="$pg_pw" psql -h "$pg_host" -U "$pg_user" -d "$pg_db" -tAc \
	    "WITH deleted AS (DELETE FROM ap_object WHERE is_object IS NOT TRUE AND (data->'to' @> to_jsonb('$actor_url'::text) OR data->'cc' @> to_jsonb('$actor_url'::text)) RETURNING id) SELECT count(*) FROM deleted;") \
	    || { echo "Warning: could not clear inbox for $actor_url (psql failed)" >&2; return 0; }
	  echo "Cleared ${count// /} inbox activities for $actor_url"
	}

	# s1_alice_d1 token (server 1) — also registers the OAuth client for server 1
	unset E2E_CLIENT_ID E2E_CLIENT_SECRET
	e2e_token "http://localhost:4000" "${E2E_S1_ALICE_LOGIN:-$E2E_LOGIN}" "${E2E_S1_ALICE_PASSWORD:-$E2E_PASSWORD}"
	echo "s1_alice token obtained for $E2E_ACTOR_ID"
	S1_ALICE_TOKEN="$E2E_ACCESS_TOKEN"; S1_ALICE_ACTOR_ID="$E2E_ACTOR_ID"
	S1_ALICE_TOKEN_ENDPOINT="$E2E_TOKEN_ENDPOINT"; S1_ALICE_AUTH_ENDPOINT="$E2E_AUTH_ENDPOINT"
	# Save server-1 client credentials so bob can reuse them (avoids UUID/ULID mismatch on second registration)
	S1_CLIENT_ID="$E2E_CLIENT_ID"; S1_CLIENT_SECRET="$E2E_CLIENT_SECRET"

	# Clear stale keyPackages + inbox so clients don't waste time re-processing old MLS messages
	PG_HOST="${POSTGRES_HOST:-localhost}" PG_USER="${POSTGRES_USER:-postgres}" PG_DB="${POSTGRES_DB:-bonfire_db}" PG_PW="${POSTGRES_PASSWORD:-}"
	echo "Clearing stale keyPackages for s1_alice..."
	clear_kp_collection "$S1_ALICE_ACTOR_ID" "$S1_ALICE_TOKEN"
	echo "Clearing stale inbox for s1_alice..."
	clear_inbox "$S1_ALICE_ACTOR_ID" "$PG_HOST" "$PG_USER" "$PG_DB" "$PG_PW"

	if [ "{{with_s2_charlie}}" = "true" ]; then
	  # s2_charlie_d1 token (server 2) — fresh client registration on server 2
	  unset E2E_CLIENT_ID E2E_CLIENT_SECRET
	  e2e_token "http://localhost:4002" "${E2E_S2_CHARLIE_LOGIN:-$E2E_LOGIN_B:-$E2E_LOGIN}" "${E2E_S2_CHARLIE_PASSWORD:-$E2E_PASSWORD_B:-$E2E_PASSWORD}"
	  echo "s2_charlie token obtained for $E2E_ACTOR_ID"
	  S2_CHARLIE_TOKEN="$E2E_ACCESS_TOKEN"; S2_CHARLIE_ACTOR_ID="$E2E_ACTOR_ID"
	  S2_CHARLIE_TOKEN_ENDPOINT="$E2E_TOKEN_ENDPOINT"; S2_CHARLIE_AUTH_ENDPOINT="$E2E_AUTH_ENDPOINT"

	  echo "Clearing stale keyPackages for s2_charlie..."
	  clear_kp_collection "$S2_CHARLIE_ACTOR_ID" "$S2_CHARLIE_TOKEN"
	  echo "Clearing stale inbox for s2_charlie..."
	  # Server 2 uses a separate DB: bonfire_dev_dance_instance_0 (config :bonfire, TestInstanceRepo, database:)
	  PG_DB_S2="${POSTGRES_DB_S2:-bonfire_dev_dance_instance_${MIX_TEST_PARTITION:-0}}"
	  clear_inbox "$S2_CHARLIE_ACTOR_ID" "$PG_HOST" "$PG_USER" "$PG_DB_S2" "$PG_PW"
	fi

	if [ "{{with_s1_bob}}" = "true" ]; then
	  # s1_bob_d1 token (server 1) — reuse alice's client to avoid UUID/ULID mismatch on second registration
	  e2e_token "http://localhost:4000" "${E2E_S1_BOB_LOGIN}" "${E2E_S1_ALICE_PASSWORD:-$E2E_PASSWORD}" "$S1_CLIENT_ID" "$S1_CLIENT_SECRET"
	  echo "s1_bob token obtained for $E2E_ACTOR_ID"
	  S1_BOB_TOKEN="$E2E_ACCESS_TOKEN"; S1_BOB_ACTOR_ID="$E2E_ACTOR_ID"
	  S1_BOB_TOKEN_ENDPOINT="$E2E_TOKEN_ENDPOINT"; S1_BOB_AUTH_ENDPOINT="$E2E_AUTH_ENDPOINT"

	  echo "Clearing stale keyPackages for s1_bob..."
	  clear_kp_collection "$S1_BOB_ACTOR_ID" "$S1_BOB_TOKEN"
	  echo "Clearing stale inbox for s1_bob..."
	  clear_inbox "$S1_BOB_ACTOR_ID" "$PG_HOST" "$PG_USER" "$PG_DB" "$PG_PW"
	fi

	echo "Rebuilding JS bundle..."
	(cd extensions/bonfire_ui_common/assets/static/tauri/assets/ap_c2s_client/js && yarn build)

	echo "Starting shared Vite dev server on port 1430..."
	(cd extensions/bonfire_ui_common/assets/static/tauri && yarn vite) &
	while ! curl -s -o /dev/null http://localhost:1430; do sleep 0.5; done
	echo "Vite ready."

	# Each instance needs its own CARGO_TARGET_DIR — cargo tauri dev holds the lock on its
	# target directory for the lifetime of the process, not just during compilation.
	# Clean isolated WebKit data stores for all test devices (numeric and legacy ASCII-UUID formats)
	rm -rf \
	  "$HOME/Library/WebKit/Bonfire/WebsiteDataStore"/0[0-9]* 2>/dev/null || true
	# Clear macOS saved application state — otherwise macOS restores old windows alongside new ones
	rm -rf \
	  "$HOME/Library/Saved Application State/cafe.bonfire.test1.savedState" \
	  "$HOME/Library/Saved Application State/cafe.bonfire.test2.savedState" \
	  "$HOME/Library/Saved Application State/cafe.bonfire.test3.savedState" \
	  "$HOME/Library/Saved Application State/cafe.bonfire.test4.savedState" 2>/dev/null || true

	echo "Starting s1_alice_d1 (socket 1, port 6275)..."
	rm -rf "$HOME/Library/Application Support/cafe.bonfire.test1" "$HOME/Library/WebKit/cafe.bonfire.test1"
	CARGO_TARGET_DIR=/tmp/bonfire-e2e-target-1 \
	TAURI_PLAYWRIGHT_SOCK=/tmp/tauri-playwright.sock TAURI_PLAYWRIGHT_PORT=6275 \
	E2E_APP_URL=http://localhost:4000 E2E_ACCESS_TOKEN="$S1_ALICE_TOKEN" E2E_ACTOR_ID="$S1_ALICE_ACTOR_ID" \
	E2E_TOKEN_ENDPOINT="$S1_ALICE_TOKEN_ENDPOINT" E2E_AUTH_ENDPOINT="$S1_ALICE_AUTH_ENDPOINT" \
	E2E_DEVICE_ID="device-1" \
	cargo tauri dev --config '{"identifier":"cafe.bonfire.test1","build":{"beforeDevCommand":""}}' --features e2e-testing --no-watch &
	while [ ! -S /tmp/tauri-playwright.sock ]; do sleep 0.5; done
	echo "s1_alice_d1 ready."

	if [ "{{with_s1_alice2}}" = "true" ]; then
	  echo "Waiting for s1_alice_d1 to publish its KeyPackage..."
	  kp_retries=0
	  until curl -sf -H "Accept: application/activity+json" "$S1_ALICE_ACTOR_ID" \
	    | python3 -c "import sys,json; d=json.load(sys.stdin); sys.exit(0 if d.get('keyPackages') else 1)" 2>/dev/null; do
	    kp_retries=$((kp_retries + 1))
	    if [ "$kp_retries" -ge 30 ]; then echo "Timed out waiting for s1_alice_d1 KeyPackage after ${kp_retries}s"; exit 1; fi
	    sleep 2
	  done
	  echo "s1_alice_d1 KeyPackage published."
	  echo "Starting s1_alice_d2 (socket 2, port 6276, same actor)..."
	  rm -rf "$HOME/Library/Application Support/cafe.bonfire.test2" "$HOME/Library/WebKit/cafe.bonfire.test2"
	  CARGO_TARGET_DIR=/tmp/bonfire-e2e-target-2 \
	  TAURI_PLAYWRIGHT_SOCK=/tmp/tauri-playwright-2.sock TAURI_PLAYWRIGHT_PORT=6276 \
	  E2E_APP_URL=http://localhost:4000 E2E_ACCESS_TOKEN="$S1_ALICE_TOKEN" E2E_ACTOR_ID="$S1_ALICE_ACTOR_ID" \
	  E2E_TOKEN_ENDPOINT="$S1_ALICE_TOKEN_ENDPOINT" E2E_AUTH_ENDPOINT="$S1_ALICE_AUTH_ENDPOINT" \
	  E2E_DEVICE_ID="device-2" \
	  cargo tauri dev --config '{"identifier":"cafe.bonfire.test2","build":{"beforeDevCommand":""}}' --features e2e-testing --no-watch &
	  while [ ! -S /tmp/tauri-playwright-2.sock ]; do sleep 0.5; done
	  echo "s1_alice_d2 ready."
	fi

	if [ "{{with_s2_charlie}}" = "true" ]; then
	  echo "Starting s2_charlie_d1 (socket 3, port 6277, server 2)..."
	  rm -rf "$HOME/Library/Application Support/cafe.bonfire.test3" "$HOME/Library/WebKit/cafe.bonfire.test3"
	  CARGO_TARGET_DIR=/tmp/bonfire-e2e-target-3 \
	  TAURI_PLAYWRIGHT_SOCK=/tmp/tauri-playwright-3.sock TAURI_PLAYWRIGHT_PORT=6277 \
	  E2E_APP_URL=http://localhost:4002 E2E_ACCESS_TOKEN="$S2_CHARLIE_TOKEN" E2E_ACTOR_ID="$S2_CHARLIE_ACTOR_ID" \
	  E2E_TOKEN_ENDPOINT="$S2_CHARLIE_TOKEN_ENDPOINT" E2E_AUTH_ENDPOINT="$S2_CHARLIE_AUTH_ENDPOINT" \
	  E2E_DEVICE_ID="device-3" \
	  cargo tauri dev --config '{"identifier":"cafe.bonfire.test3","build":{"beforeDevCommand":""}}' --features e2e-testing --no-watch &
	  while [ ! -S /tmp/tauri-playwright-3.sock ]; do sleep 0.5; done
	  echo "s2_charlie_d1 ready."
	fi

	if [ "{{with_s1_bob}}" = "true" ]; then
	  echo "Starting s1_bob_d1 (socket 4, port 6278, server 1)..."
	  rm -rf "$HOME/Library/Application Support/cafe.bonfire.test4" "$HOME/Library/WebKit/cafe.bonfire.test4"
	  CARGO_TARGET_DIR=/tmp/bonfire-e2e-target-4 \
	  TAURI_PLAYWRIGHT_SOCK=/tmp/tauri-playwright-4.sock TAURI_PLAYWRIGHT_PORT=6278 \
	  E2E_APP_URL=http://localhost:4000 E2E_ACCESS_TOKEN="$S1_BOB_TOKEN" E2E_ACTOR_ID="$S1_BOB_ACTOR_ID" \
	  E2E_TOKEN_ENDPOINT="$S1_BOB_TOKEN_ENDPOINT" E2E_AUTH_ENDPOINT="$S1_BOB_AUTH_ENDPOINT" \
	  E2E_DEVICE_ID="device-4" \
	  cargo tauri dev --config '{"identifier":"cafe.bonfire.test4","build":{"beforeDevCommand":""}}' --features e2e-testing --no-watch &
	  while [ ! -S /tmp/tauri-playwright-4.sock ]; do sleep 0.5; done
	  echo "s1_bob_d1 ready."
	fi

	export E2E_DEVICE_S1_ALICE2={{ if with_s1_alice2 == "true" { "1" } else { "" } }}
	export E2E_DEVICE_S2_CHARLIE={{ if with_s2_charlie == "true" { "1" } else { "" } }}
	export E2E_DEVICE_S1_BOB={{ if with_s1_bob == "true" { "1" } else { "" } }}
	cd extensions/bonfire_ui_common/assets/static/tauri && yarn test {{ if grep != "" { "'--grep' '" + grep + "'" } else { "" } }} {{ if exclude_grep != "" { "'--grep-invert' " + exclude_grep } else { "" } }} {{pw_flags}}

# Drop the dance instance DB (so it gets re-created and re-migrated on next startup)
dev-dance-db-down:
	TEST_INSTANCE=yes just mix ecto.drop --force -r Bonfire.Common.TestInstanceRepo

# Internal: spawn a bore tunnel on bore_port, set HOSTNAME, then run TUNNELED_CMD
_with-bore-tunnel bore_port="1": services
	#!/usr/bin/env bash
	( trap '' INT; just tunnel-bore {{bore_port}} ) &
	tunnel_pid=$!
	trap "kill $tunnel_pid 2>/dev/null" EXIT
	HOSTNAME="{{bore_port}}.{{BORE_SERVER}}" PUBLIC_PORT=443 FEDERATE=yes HOT_CODE_RELOAD=0 PHX_SERVER=yes TUNNELED=yes eval "$TUNNELED_CMD"

# runs `cmd` (the dev server by default) tunnelled, and in "dance" mode the test instance tunnelled too
_with-federate-tunneled bore_port1="1" bore_port2="2" mode='' cmd="just _dev":
	#!/usr/bin/env bash
	if [ "{{mode}}" = "dance" ]; then
		( trap '' INT; just tunnel-bore {{bore_port2}} ${TEST_INSTANCE_SERVER_PORT:-4002} ) &
		extra_pid=$!
		trap "kill $extra_pid 2>/dev/null" EXIT
		export TEST_INSTANCE=yes
		export TEST_INSTANCE_HOSTNAME="{{bore_port2}}.{{BORE_SERVER}}"
	fi
	TUNNELED_CMD="{{cmd}}" just _with-bore-tunnel {{bore_port1}}

dev-docker *args='': docker-stop-web
	just docker-compose {{args}} run -e HOT_CODE_RELOAD=0 --name $WEB_CONTAINER --service-ports web

# Generate docs from code & readmes
docs *args='':
	just mix docs {{args}}

# Analyse the codebase and generate some reports. Requires Graphviz and SQLite
arch:
	just mix arch.collect --no-coverage --include-deps 'bonfire' --include-deps 'bonfire_*' --include-deps 'activity_pub'
	just mix arch.report --format livemd
# just mix arch.explore.static
# just mix arch.explore.xrefs
# just mix arch.explore.apps
# -MIX_ENV=test just mix arch.explore.coverage
# just mix arch.dsm
# just mix arch.report.html
# mkdir -p reports/dev/static/html/data/
# just mix arch.apps.xref --format mermaid --out reports/dev/static/html/data/apps.mermaid
# just mix arch.apps.xref --format svg --out reports/dev/static/html/data/apps.svg
# just mix arch.xref --format svg --out reports/dev/static/modules.png Bonfire.Web.Router Bonfire.UI.Social.Routes Bonfire.UI.Me.Routes

# Compile the app + extensions
compile *args='':
	just mix bonfire.extension.compile {{args}}
	just mix compile {{args}}

# Force the app + extensions to recompile
recompile *args='':
	just compile --force {{args}}

dev-test: 
	@MIX_ENV=test PHX_SERVER=yes just dev-run

# Run the app in dev mode, as a background service
dev-bg: init
	{{ if WITH_DOCKER == "total" { "just docker-stop-web && just docker-compose run --detach --name $WEB_CONTAINER --service-ports web elixir -S mix phx.server" } else { 'elixir --erl "-detached" -S mix phx.server && echo "Running in background..." && (ps au | grep beam)' } }}

# Run latest database migrations (eg. after adding/upgrading an app/extension)
# Create the database if it doesn't exist yet. Normally unnecessary (the app creates it at boot, which is how the test DB comes into being during `just test`), but needed by anything that talks to the DB WITHOUT booting the app — e.g. the CI down-migrations check.
db-create: services
	just mix "ecto.create --quiet"

db-migrate: services
	just mix "ecto.migrate"
#	just mix "excellent_migrations.migrate"

db-migration-checks: services
	just mix "excellent_migrations.migrate"

# Run latest database seeds (eg. inserting required data after adding/upgrading an app/extension)
db-seeds: db-migrate
	just mix "ecto.seeds"

# Reset the DB (caution: this means DATA LOSS)
db-reset: services dev-search-reset db-pre-migrations
	just mix "ecto.reset"

# Backup and then Upgrade the Postgres DB version (NOTE: does not work with Postgis geo extension) using https://github.com/pgautoupgrade/docker-pgautoupgrade 
db-upgrade-dev version="15": db-dump-dev 
	just _db-upgrade-dev {{version}}

_db-upgrade-dev version="15": docker-stop
	DB_DOCKER_IMAGE=pgautoupgrade/pgautoupgrade:{{version}}-alpine PGAUTO_ONESHOT=yes just docker-compose up db 

db-dump-dev: 
	just services db
	just _db-dump docker-compose.yml 

dev-search-reset: dev-search-reset-docker
	rm -rf data/search/dev
# TODO: how to reset sonic index?

dev-search-reset-docker:
	#!/usr/bin/env bash
	set -euo pipefail
	adapter="${SEARCH_ADAPTER:-sonic}"
	svc=$([ "$adapter" = "sonic" ] && echo "sonic" || echo "search")
	[ "{{ WITH_DOCKER }}" != "no" ] && just docker-compose rm -s -v "$svc" || true

# Rollback previous DB migration (caution: this means DATA LOSS)
db-rollback: services
	just mix "ecto.rollback"

# Rollback ALL DB migrations (caution: this means DATA LOSS)
db-rollback-all: services
	just mix "ecto.rollback --all"

# Checks that every migration rolls back: creates the database, migrates it up, then rolls everything back. Always the test database (MIX_ENV=test), as the rollback drops every table. Create and migrate come first because the test database is normally created when the app boots during `mix test`, and without it `ecto.rollback` finds no database
db-check-down-migrations:
	MIX_ENV=test just db-create
	MIX_ENV=test just db-migrate
	MIX_ENV=test just db-rollback-all

#### UPDATE COMMANDS ####

# Update the dev app and all dependencies/extensions/forks, and run migrations
update: _pre_init update-repo prepare update-clones update-deps js-deps-fetch
	just deps-get
	just _deps-post-get
#   just mix compile
#	just db-migrate

# Update the app and Bonfire extensions in ./deps
update-app: update-repo update-deps

@db-clean-migrations:
	rm -rf ./priv/repo/*
	mkdir -p ./priv/repo/migrations
# rm -rf ./flavours/*/priv/repo/migrations/*
# rm -rf deps/bonfire/priv/repo/*
# rm -rf extensions/bonfire/priv/repo/*

_pre-update-deps: 
	@rm -rf deps/*/assets/pnpm-lock.yaml
	@rm -rf deps/*/assets/yarn.lock

# Update Bonfire extensions in ./deps
update-deps: _pre-update-deps
	just mix-remote updates

update-repo: _pre-contrib-hooks
	just git-publish . pull

update-repo-pull:
	just git-publish . pull only

# Update to the latest Bonfire extensions in ./deps
update-deps-bonfire:
	just mix-remote bonfire.deps.update

# Same, but also covering extensions that only exist in OTHER flavours, whose pins are invisible from here and so go stale forever (see `WITH_ALL_FLAVOUR_DEPS` in lib/mix/mixer.ex)
update-deps-bonfire-all-flavours:
	WITH_ALL_FLAVOUR_DEPS=1 just update-deps-bonfire

# Update every single dependency (use with caution)
update-deps-all: _pre-update-deps
	just update-deps-js
	just _assets-ln
	just update-clones
	COMPILE_DISABLED_EXTENSIONS=all just mix-remote "deps.update --all"
	just _deps-post-get
	just js-ext-deps outdated
	-just mix "hex.outdated --all"

# Update every single dependency (use with caution)
update-deps-js: 
	just js-ext-deps
	just js-ext-deps up
	rm -rf deps/*/*/yarn.lock

# Update one dep, or several as a quoted list (eg. `just update-dep needle` or `just update-dep "needle bonfire_social"`).
# Give a message to commit each clone's changes without being prompted for one.
update-dep deps message='': _pre-update-deps
	just update-dep-simple "$deps" "$message"
	just _deps-post-get
	./js-deps-get.sh "$deps"

# always with WITH_ALL_FLAVOUR_DEPS: naming a dep explicitly means you want it found, and without it Mix answers "Unknown dependency" for anything outside the current flavour
update-dep-simple deps message='':
	#!/usr/bin/env bash
	set -e # a clone that didn't publish must not get locked in below
	for dep in {{deps}}; do just update-clone "$dep" pull "" 0 0 "{{message}}" || echo "skipped"; done
	COMPILE_DISABLED_EXTENSIONS=all WITH_ALL_FLAVOUR_DEPS=1 just mix-remote "deps.update {{deps}}"

# Fetch every clone up front with Jungle so each can rebase directly, falling back to pulling them one by one.
# mindepth 1: the clones themselves, not extensions/ and forks/, which git resolves to the app repo
update-clones extra='' message='':
	#!/usr/bin/env bash
	if just git-fetch-all; then cmd=rebase; else echo "Fetching all clones with Jungle didn't work, will fetch one by one instead."; cmd=pull; fi
	just update-clone-path "$CLONES_PATHS" "$cmd" 1 1 "{{extra}}" "{{message}}"

# Pull the latest commits from one clone (in whichever of extensions/ or forks/ it lives)
update-clone dep cmd='pull' extra='' mindepth='0' maxdepth='0' message='':
	just update-clone-path "${CLONES_EXTENSIONS_PATH}{{dep}} ${CLONES_EXTRA_PATH}{{dep}}" {{cmd}} {{mindepth}} {{maxdepth}} "{{extra}}" "{{message}}"

# Publish each clone found under `paths` (space separated, missing ones are ignored).
# Carries on when one of them fails, then lists them all and exits non-zero, so that a bad
# rebase can't be scrolled past unnoticed.
update-clone-path paths cmd='pull' mindepth='0' maxdepth='1' extra='' message='':
	#!/usr/bin/env bash
	chmod +x git-publish.sh
	found=0
	failed=()

	while IFS= read -r dir; do
		found=$((found + 1))
		./git-publish.sh "$dir" "{{cmd}}" "{{extra}}" "{{message}}" || failed+=("$dir")
	done < <(find {{paths}} -mindepth {{mindepth}} -maxdepth {{maxdepth}} -type d 2>/dev/null)

	if [ "$found" -eq 0 ]; then
		echo "No clone found at: {{paths}}" >&2
		exit 1
	fi

	if [ ${#failed[@]} -gt 0 ]; then
		printf '\n!! %s of %s clone(s) failed, see the error printed under each one above:\n' "${#failed[@]}" "$found" >&2
		printf '  %s\n' "${failed[@]}" >&2
		exit 1
	fi

# Fetch locked versions of deps (Elixir and JS), including ones also cloned locally
@deps-fetch *args='':
	just deps-fetch-only {{args}}
	just _deps-post-get

@deps-fetch-only *args='':
	just deps-get {{args}}
	-just mix-remote deps.get {{args}} || echo "Oops, could not download mix deps"
	just js-deps-fetch

# Fetch locked versions of Elixir deps (except ones also cloned locally)
@deps-get *args='':
	just mix deps.get {{args}}

@_deps-post-get: extension-post-install
	mkdir -p data
	mkdir -p data/uploads
	mkdir -p priv/static/data
	-cd priv/static/data && ln -s ../../../data/uploads
# 	ln -sf ../../../priv/static extensions/bonfire/priv/static || ln -sf ../../../priv/static deps/bonfire/priv/static || echo "Could not find a priv/static dir to use"
# -cd deps/bonfire/priv && ln -sf ../../../priv/repo
# -cd extensions/bonfire/priv && ln -sf ../../../priv/repo 

deps-clean *args='':
	just mix deps.clean --build {{args}}

@deps-clean-bonfire:
	just mix bonfire.deps.clean

@deps-clean-data:
	just mix bonfire.deps.clean.data

@deps-clean-api:
	just mix bonfire.deps.clean.api

# Drop the builds of every dep whose schemas take fields or assocs from config (`Exto.flex_schema`, which every Needle schema calls), so they compile again with the config as it is now: Mix does not recompile a dep for a config change. Run after changing stitching locally; CI runs it when its build cache only partially matched. The apps are read from the config rather than listed, so a newly stitched schema is covered: every app `config/bonfire_data.exs` configures, plus every app configured for `Bonfire.Social.FeedFilters`. Needs no Mix, so it can run before hex is installed.
deps-clean-stitched:
	#!/usr/bin/env bash
	set -euo pipefail
	apps=$( (grep -hoE '^config :[a-z0-9_]+, [A-Z][A-Za-z0-9.]+' config/bonfire_data.exs; grep -hoE '^config :[a-z0-9_]+, Bonfire\.Social\.FeedFilters' config/*.exs) | awk '{print $2}' | tr -d ':,' | sort -u)
	echo "Rebuilding stitched schemas in: $apps"
	for app in $apps; do rm -rf _build/*/lib/$app; done

@deps-clean-web:
	just deps-clean plug
	just deps-clean phoenix_html
	just deps-clean bonfire_ui_common
#	just deps-clean bonfire

#### DEPENDENCY & EXTENSION RELATED COMMANDS ####

js-deps-fetch: js-ext-deps _assets-ln

# Rebuild the main stylesheet (`priv/static/assets/bonfire_basic.css`) once, with Tailwind, as `watch.css` does on every change in dev: for when no watcher is running, eg. before browser tests that depend on new CSS
[working-directory: 'extensions/bonfire_ui_common/assets']
assets-build-css:
	yarn build.css

# Rebuild all of bonfire_ui_common's assets once: static files, CSS and the JS bundles
[working-directory: 'extensions/bonfire_ui_common/assets']
assets-build:
	yarn build

# Build each extension's own JS bundles. Extensions that ship a `build` script in their assets/package.json own their bundle entirely (deps, loaders, output path), rather than bonfire_ui_common's build chain needing an entry per extension.
js-ext-build: (js-ext-deps "build.ext")

# Watch each extension's own JS bundles (runs them in parallel and blocks, for `watchers:` in dev)
js-ext-watch: (js-ext-deps "watch.ext")

# Bump each cloned extension's yarn pin + lockfile to current stable (skips deps/; review & commit per extension)
js-ext-yarn-bump: (js-ext-deps "yarn.bump")

@js-ext-deps yrn_args='':
	chmod +x ./config/current_flavour/deps.js.sh
	just cmd ./config/current_flavour/deps.js.sh $yrn_args

@_assets-ln:
	{{ if path_exists("extensions/bonfire_ui_common")=="true" { "ln -sf extensions/bonfire_ui_common/assets && echo Assets served from the local UI.Common extension will be used" } else {"ln -sf deps/bonfire_ui_common/assets "} }}

deps-outdated: deps-unlock-unused
	@just mix-remote deps.get
	@just mix-remote "hex.outdated --all"

deps-clean-unused:
	@just mix "deps.clean --build --unused"

deps-unlock-unused:
	@just mix "deps.clean --unlock --unused"

dep-clean dep:
	@just mix "deps.clean $dep --build"
# @just mix "deps.clean bonfire --build"

dep-clone dep:
	just dep-clone-local {{dep}} https://github.com/bonfire-networks/{{dep}}

# Clone a git dep and use the local version, eg: `just dep-clone-local bonfire_me https://github.com/bonfire-networks/bonfire_me`
dep-clone-local dep repo:
	git clone {{repo}} {{CLONES_EXTENSIONS_PATH}}{{dep}} 2> /dev/null || (cd {{CLONES_EXTENSIONS_PATH}}{{dep}} ; git pull)
	echo "Remember to add this to ./config/current_flavour/deps.path: {{dep}} = \"{{CLONES_EXTENSIONS_PATH}}{{dep}}\""
# just dep-go-local dep=$dep

# Clone all bonfire deps / extensions
deps-clone-local-all:
	curl -s https://api.github.com/orgs/bonfire-networks/repos?per_page=500 | ruby -rrubygems -e 'require "json"; JSON.load(STDIN.read).each { |repo| %x[just dep.clone.local dep="#{repo["name"]}" repo="#{repo["ssh_url"]}" ]}'

# Switch to using a local path, eg: just dep.go.local needle
# dep-go-local dep:
# 	just dep-go-local-path $dep $CLONES_EXTENSIONS_PATH$dep

# Switch to using a local path, specifying the path, eg: just dep.go.local dep=needle path=./libs/needle
# dep-go-local-path dep path:
# 	just dep-local add $dep $path
# 	just dep-local enable $dep $path

# Switch to using a git repo, eg: just dep.go.git needle https://github.com/bonfire-networks/needle (specifying the repo is optional if previously specified)
# dep-go-git dep repo:
# 	-just dep-git add $dep $repo
# 	just dep-git enable $dep NA
# 	just dep-local disable $dep NA

# Switch to using a library from hex.pm, eg: just dep.go.hex dep="needle" version="_> 0.2" (specifying the version is optional if previously specified)
# dep-go-hex dep version:
# 	-just dep-hex add dep=$dep version=$version
# 	just dep-hex enable $dep NA
# 	just dep-git disable $dep NA
# 	just dep-local disable $dep NA

# add/enable/disable/delete a hex dep with messctl command, eg: `just dep-hex enable needle 0.2`
# dep-hex command dep version:
# 	just messctl "$command $dep $version"
# 	just mix "deps.clean $dep"

# add/enable/disable/delete a git dep with messctl command, eg: `just dep-hex enable needle https://github.com/bonfire-networks/needle
# dep-git command dep repo:
# 	just messctl "$command $dep $repo config/deps.git"
# 	just mix "deps.clean $dep"

# add/enable/disable/delete a local dep with messctl command, eg: `just dep-hex enable needle ./libs/needle`
# dep-local command dep path:
# 	just messctl "$command $dep $path config/deps.path"
# 	just mix "deps.clean $dep"

# Utility to manage the deps in deps.hex, deps.git, and deps.path (eg. `just messctl help`)
# messctl *args='': 
# 	{{ if WITH_DOCKER == "no" { "messctl $args" } else { "just docker-compose run web messctl $args" } }}

#### CONTRIBUTION RELATED COMMANDS ####

_pre-push-hooks: _pre-contrib-hooks
	just icons-uniq
	just mix format 
# just deps-clean bonfire
# just mix format.all  # FIXME
# just mix changelog

# Writes docs/CHANGELOG-autogenerated.md (`mix changelog`, which fetches from GitHub) and fails when it has no entries, which means that fetch failed. FEDERATE=yes, as the test env mocks HTTP (Tesla.Mock in config/test.exs) unless federating, and the fetch then fails quietly
changelog:
	FEDERATE=yes just mix changelog
	grep -q '^- ' docs/CHANGELOG-autogenerated.md || { echo "The changelog has no entries, so the GitHub fetch probably failed: see the log above" >&2; exit 1; }

_pre-contrib-hooks: config_follow_symlinks
	-ex +%s,/extensions/,/deps/,e -scwq config/deps.hooks.js
	rm -rf forks/*/data/uploads/favicons/
	rm -rf extensions/*/data/uploads/favicons/
	rm -rf extensions/bonfire_*/config/current_flavour/assets
# -sed -i '' 's,/extensions/,/deps/,' config/deps.hooks.js

icons-uniq:
	sort -u -o assets/static/images/icons/icons.css assets/static/images/icons/icons.css

# Push all changes to the app and clones
contrib message='': _pre-push-hooks 
	just contrib-clones "{{message}}"
	just git-publish "." "pull" "commit" "{{message}}"

# Push all changes to the app and extensions in clones, increment the app version number, and push a new version/release
contrib-release: _pre-push-hooks contrib-clones update contrib-app-release

# Rebase app's repo and push all changes to the app
contrib-app-only: _pre-push-hooks update-repo git-publish

# Increment the app version number and commit/push
contrib-app-release: _pre-push-hooks contrib-app-release-increment git-publish

# Increment the app version number
@contrib-app-release-increment:
	just escript_common release "./ $APP_VSN_EXTRA"

contrib-clones message='': (update-clones "" message)

# Push one clone's changes, then update the app to use it. Takes several as a quoted list,
# eg. `just contrib-dep-update bonfire_social "fix the thing"` or `just contrib-dep-update "bonfire_social bonfire_ui_social" "fix the thing"`
contrib-dep-update deps message='': _pre-push-hooks
	just update-dep "{{deps}}" "{{message}}"


contrib-rel-push: contrib-release rel-build rel-push

# Count lines of code (requires cloc: `brew install cloc`)
cloc:
	cloc lib config extensions/*/lib extensions/*/test test

# Fetch latest remote commits from all clones / git repos (does not checkout or rebase though)
git-fetch-all:
  just escript_dep jungle
# jungle git fetch || just escript_dep jungle # ^ experimental: replaced racket script with escript

# Run the git add command on each clone
git-clones-add: deps-git-fix
	find $CLONES_PATHS -mindepth 1 -maxdepth 1 -type d -exec echo add {} \; -exec git -C '{}' add --all . \;

# Run a git status on each clone
git-clones-status:
	@jungle git status || find $CLONES_PATHS -mindepth 1 -maxdepth 1 -type d -exec echo {} \; -exec git -C '{}' status \;

# Run a git command on each clone (eg. `just git-clones pull` pulls the latest version of all local deps from its git remote
git-clones command:
	@find $CLONES_PATHS -mindepth 1 -maxdepth 1 -type d -exec echo $command {} \; -exec git -C '{}' $command \;

# List all diffs in clones
git-diff:
	@find $CLONES_PATHS -mindepth 1 -maxdepth 1 -type d -exec echo {} \; -exec git -C '{}' --no-pager diff --color --exit-code \;

# Run a git command on each dep, to ignore chmod changes
deps-git-fix:
	find ./deps -mindepth 1 -maxdepth 1 -type d -exec git -C '{}' config core.fileMode false \;
	find ./forks -mindepth 1 -maxdepth 1 -type d -exec git -C '{}' config core.fileMode false \;

# Draft-merge another branch, eg `just git-merge with-valueflows-api` to merge branch `with-valueflows-api` into the current one
@git-merge branch:
	git merge --no-ff --no-commit $branch

# Find any git conflicts in clones
@git-conflicts:
	find $CLONES_PATHS -mindepth 1 -maxdepth 1 -type d -exec echo add {} \; -exec git -C '{}' diff --name-only --diff-filter=U \;

@git-publish dir='.' cmd='pull' extra='' message='':
	chmod +x git-publish.sh
	./git-publish.sh {{dir}} {{cmd}} {{extra}} {{message}}

#### TESTING RELATED COMMANDS ####

# Run tests. You can also run only specific tests, eg: `just test extensions/bonfire_social/test`
test path *args='': services
	just test_run `just test_convert_path "{{path}}"` {{args}}

# Runs `cmd` holding the lock `name`, so runs that would collide take turns: a second one waits for the first, eg. `just with-lock test-run mix test`. Taken in the shell before the command starts, so nothing about it reaches the BEAM (a test node name did, and broke partitioned compiles). The lock is a kernel `flock(2)` lock on `/tmp/bonfire-<name>.flock`, taken with `/usr/bin/lockf -k` on macOS (its man page guarantees waiters get the lock in the order they asked) or util-linux `flock` on Linux. The kernel frees the lock when its holder dies, so a dead run can't leave it behind and nothing needs clearing. When neither tool is installed (eg. a CI image without util-linux), the command runs without the lock, with a note on stderr. A waiter first tries without waiting, and if the lock is held it prints "Waiting for …, held by <pid>" once and then blocks. The holder writes its pid and start time to `/tmp/bonfire-<name>.flock.holder`, which only feeds that message and the nested-call check. A nested call, where the holder is one of this run's own parent processes (eg. `with-lock test-run just test …`, as `just test` takes the lock itself), would wait for itself forever: it prints a warning and runs the command without waiting instead. The command's exit status passes through.
with-lock name +cmd:
	#!/usr/bin/env bash
	set -e
	name="$1"
	shift
	lock="/tmp/bonfire-$name.flock"
	holder_file="$lock.holder"
	started() { ps -p "$1" -o lstart= 2>/dev/null; }
	ancestor() { p=$$; while [ -n "$p" ] && [ "$p" -gt 1 ]; do [ "$p" = "$1" ] && return 0; p=$(ps -o ppid= -p "$p" 2>/dev/null | tr -d ' '); done; return 1; }
	# A pid is alive if it exists and, when its start time was recorded, still started at that time (else the pid was reused)
	alive() { [ -n "$1" ] && kill -0 "$1" 2>/dev/null && { [ -z "$2" ] || [ "$(started "$1")" = "$2" ]; }; }
	if [ -n "${_BONFIRE_WITH_LOCK_HELD:-}" ]; then
		# This copy of the script runs under the lock (started by lockf or flock below)
		rm -f "$_BONFIRE_WITH_LOCK_HELD"
		unset _BONFIRE_WITH_LOCK_HELD
		# Diagnostic only, for the waiting message and the nested-call check: the lock itself is the kernel's
		printf '%s\n%s\n' $$ "$(started $$)" > "$holder_file"
		trap 'rm -f "$holder_file"' EXIT
		status=0
		"$@" || status=$?
		exit "$status"
	fi
	# Runs this script again under the lock, with `$1` as the wait: `0` returns 75 at once when another run holds the lock, empty waits until it is free. lockf and `flock -o` don't pass the lock's file descriptor to the command, so anything the command leaves running (eg. epmd) doesn't keep the lock. lockf's command form keeps waiters in order, which its file descriptor form (`lockf 9`) doesn't
	if [ -x /usr/bin/lockf ]; then
		locked() { /usr/bin/lockf -k -s ${1:+-t "$1"} "$lock" "$BASH" "$0" "$name" "${@:2}"; }
	elif command -v flock >/dev/null 2>&1; then
		locked() { if [ -n "$1" ]; then flock -o -E 75 -w "$1" "$lock" "$BASH" "$0" "$name" "${@:2}"; else flock -o "$lock" "$BASH" "$0" "$name" "${@:2}"; fi; }
	else
		echo "with-lock: neither lockf nor flock is installed, so running without the lock $lock" >&2
		exec "$@"
	fi
	# The run under the lock deletes this file first, so the file still being there means the command didn't start
	export _BONFIRE_WITH_LOCK_HELD=$(mktemp /tmp/bonfire-with-lock.XXXXXX)
	trap 'rm -f "$_BONFIRE_WITH_LOCK_HELD"' EXIT
	status=0
	locked 0 "$@" || status=$?
	[ -e "$_BONFIRE_WITH_LOCK_HELD" ] || exit "$status"
	[ "$status" = 75 ] || { echo "with-lock: could not take the lock $lock (exit $status)" >&2; exit "$status"; }
	holder=$(sed -n 1p "$holder_file" 2>/dev/null || true)
	if [ -n "$holder" ] && alive "$holder" "$(sed -n 2p "$holder_file" 2>/dev/null || true)" && ancestor "$holder"; then
		echo "WARNING: nested 'with-lock $name': the lock $lock is already held by $holder, which started this run, so waiting for it would wait forever. Running without waiting. Don't wrap a recipe that already takes this lock (eg. 'just test', 'just test-federation-dance') in 'with-lock'." >&2
		rm -f "$_BONFIRE_WITH_LOCK_HELD"
		unset _BONFIRE_WITH_LOCK_HELD
		exec "$@"
	fi
	echo "Waiting for $lock, held by ${holder:-a run that is starting}..."
	status=0
	locked "" "$@" || status=$?
	exit "$status"

# One run at a time: every session and agent shares the test database and `_build`, so a second run waits for the first (see `with-lock`)
test_run *args='': services
	@echo "Testing with {{args}}..."
	@just with-lock test-run env MIX_ENV=test TEST_UI_ASYNC=no just mix test `just test_minimum_excludes` $( [ "${TEST_PARTITIONS:-1}" -gt 1 ] && echo "--partitions $TEST_PARTITIONS" ) {{args}}

test-backend path='' *args='': services
	MIX_TEST_ONLY=backend just test_run `just test_convert_path {{path}}` --exclude ui --exclude federation --exclude ap_lib `just test_default_excludes` {{args}}

test-ui path='' *args='': services
	MIX_TEST_ONLY=ui just test_run `just test_convert_path {{path}}`  --exclude backend --exclude federation --exclude ap_lib `just test_default_excludes` {{args}}

test-ui-browser path='' *args='': services
	PHX_SERVER=yes MIX_TEST_ONLY=ui just test_run `just test_convert_path {{path}}` --exclude backend --exclude federation --exclude ap_lib `just test_default_excludes` --only browser {{args}}

# Download the browser and driver that the Playwright browser tests use (once, and again when phoenix_test_playwright is updated)
test-ui-browser-install *args='':
	MIX_ENV=test just mix playwright.install chromium --no-shell {{args}}

test-others path='' *args='': services
	MIX_TEST_ONLY=backend just test_run `just test_convert_path {{path}}` {{others_excludes}} --exclude federation `just test_default_excludes` {{args}}

# Run a fork's own test suite (forks/<fork>) against the services, eg: just test-fork paginator test/paginator/config_test.exs. Args go to `mix test`.
test-fork fork *args='': services
	#!/usr/bin/env bash
	set -euo pipefail
	# .env sets MIX_ENV=dev, which `mix test` would honour, leaving test/support off elixirc_paths
	export MIX_ENV=test
	# the services publish on loopback, so reach them there rather than via .env's in-network hosts
	export POSTGRES_HOST=127.0.0.1
	export SONIC_HOST=127.0.0.1
	# the fork's checkout when cloned for development, else the pinned git dependency (as in CI)
	dir=forks/{{fork}}
	[ -d "$dir" ] || dir=deps/{{fork}}
	[ -d "$dir" ] || { echo "No forks/{{fork}} or deps/{{fork}} to test"; exit 1; }
	cd "$dir"
	# a fork's own mix.lock can lag behind its deps' requirements: re-resolve it if so
	mix deps.get || { mix deps.unlock --all; mix deps.get; }
	exec mix test {{args}}

# Run the sonix fork's own suite (Sonic client + connection handling). Needs the sonic service, and docker for the tests that spin up a throwaway Sonic.
test-sonix *args='':
	#!/usr/bin/env bash
	set -euo pipefail
	env_file=$(readlink .env 2>/dev/null || echo .env)
	export SONIC_PORT="${SONIC_PORT:-1491}"
	export SONIC_PASSWORD=$(grep -h '^SONIC_PASSWORD=' "$env_file" 2>/dev/null | head -1 | cut -d= -f2-)
	exec just test-fork sonix {{args}}

# Run the paginator fork's own suite (cursor pagination SQL and pages), in its own `paginator_test` database on the db service's Postgres.
test-paginator *args='': (test-fork "paginator" args)

# Generate the spec GraphQL from the vf-linkml clone (needs uvx; VF_LINKML_PATH overrides the clone path), then compare Bonfire and vf-graphql with it
test-vf-alignment:
	#!/usr/bin/env bash
	set -euo pipefail
	vf_linkml="${VF_LINKML_PATH:-../../vf-linkml}"
	mkdir -p _build/vf-alignment
	uvx --from linkml gen-graphql "$vf_linkml/schema/valueflows.yaml" > _build/vf-alignment/valueflows.graphql
	export VF_SPEC_GRAPHQL_PATH="$PWD/_build/vf-alignment/valueflows.graphql"
	just test extensions/bonfire_valueflows/test/vf_graphql_schema_alignment_test.exs

test_default_excludes:
	@echo "--exclude live_federation --exclude live_fasp --exclude test_instance --exclude masto_api --exclude masto_api_coverage --exclude integration `just test_minimum_excludes`"

test_minimum_excludes:
	@echo "--exclude todo --exclude skip --exclude fixme --exclude benchmark --exclude explain"

# Run only stale tests
test-stale path='' *args='': services
	@echo "Testing with {{args}}..."
	MIX_ENV=test just mix test  `just test_convert_path {{path}}`  --stale {{args}}

# Run tests (ignoring changes in local clones)
test-remote path='' *args='': services
	@echo "Testing with {{args}}..."
	MIX_ENV=test just mix-remote test  `just test_convert_path {{path}}`  {{args}}

# Run stale tests, and wait for changes to any module code, and re-run affected tests
test-watch path='' *args='': services
	@echo "Testing {{args}}..."
	MIX_ENV=test TEST_WITH_MNEME=no just mix test.watch `just test_convert_path {{path}}`   --stale --exclude mneme `just test_default_excludes` {{args}}

test-watch-mneme path='' *args='': services
	@echo "Testing {{args}}..."
	MIX_ENV=test just mix mneme.watch  `just test_convert_path {{path}}`  --stale --include mneme {{args}}

test-watch-full path='' *args='': services
	@echo "Testing {{args}}..."
	MIX_ENV=test TEST_WITH_MNEME=no just mix test.watch  `just test_convert_path {{path}}`  --exclude mneme {{args}}
# MIX_ENV=test just mix mneme.watch {{args}}

# Run stale tests, and wait for changes to any module code, and re-run affected tests, and interactively choose which tests to run
test-interactive path='' *args='': services
	@MIX_ENV=test just mix test.interactive  `just test_convert_path {{path}}` --stale {{args}}

# Run all Mastodon API tests (tagged with :masto_api or :masto_api_coverage)
test-masto-api *args='': services
	@echo "Running Mastodon API tests..."
	MIX_ENV=test just mix test `just test_minimum_excludes` --only masto_api --only masto_api_coverage {{args}}

# Run Mastodon API coverage report
test-masto-api-coverage *args='': services
	@echo "Running Mastodon API coverage report..."
	MIX_ENV=test just mix test `just test_minimum_excludes` --only masto_api_coverage {{args}}

ap_lib := if path_exists("forks/activity_pub/test/activity_pub/")=="true" { "forks/activity_pub/test/activity_pub/" } else { "deps/activity_pub/test/activity_pub/" }
ap_ext := if path_exists("extensions/bonfire_federate_activitypub/test/")=="true" { "extensions/bonfire_federate_activitypub/test/" } else { "deps/bonfire_federate_activitypub/test/" }
ap_integration := ap_ext+"activity_pub_integration/"
ap_boundaries := ap_ext+"boundaries/"
open_id_ext := if path_exists("extensions/bonfire_open_id/test/")=="true" { "extensions/bonfire_open_id/test/" } else { "deps/bonfire_open_id/test/" }
# common excludes shared by the various "others"/fallback runners
others_excludes := "--exclude ui --exclude browser --exclude backend --exclude ap_lib"
# federation "others"/fallback: shares the common base but keeps federation tests, and drops the buckets with their own cmds (masto-api/openid); also keeps external-service :integration tests opt-in (like test_default_excludes does for the other suites)
federation_others_excludes := others_excludes + " --exclude masto_api --exclude masto_api_coverage --exclude openid --exclude integration"
# ap_two := "forks/bonfire_federate_activitypub/test/dance"

test-federation TEST_CMD="test_run": _test-dance-positions
	just _test-federation_script "test_run"
	just _test-dance-positions
    
test-federation-all: 
    just _test-federation_script "test_run_continue"

_test-federation_script TEST_CMD="test_run": services 
    #!/usr/bin/env bash
    set +e
    EXIT_CODE_SUM=0
    
    # Run all test commands, summing exit codes
    just $TEST_CMD {{ ap_lib }}
    EXIT_CODE_SUM=$((EXIT_CODE_SUM+$?))
    
    just $TEST_CMD {{ federation_others_excludes }}
    EXIT_CODE_SUM=$((EXIT_CODE_SUM+$?))
    
    just _test-dance-positions
    just _test-db-dance-reset
    
    ENABLE_RATE_LIMIT=no TEST_INSTANCE=yes HOSTNAME=localhost PUBLIC_PORT=4000 just $TEST_CMD "--exclude rate_limit --only test_instance" {{ ap_ext }}
    EXIT_CODE_SUM=$((EXIT_CODE_SUM+$?))
    
    # Output a summary - simple pass/fail
    if [ $EXIT_CODE_SUM -ne 0 ]; then
        echo "❌ $EXIT_CODE_SUM federation tests failed"
        exit 1
    else
        echo "✅ All federation tests passed"
        exit 0
    fi

# Run tests but always continue to next command regardless of failures
test_run_continue *args='': 
    #!/usr/bin/env bash
    set +e
    just test {{args}}
    exit $?

# Feed a folder of generated ActivityStreams documents through our incoming federation code, and report which crash or lose data (see the moduledoc of the test). Only on demand: an ordinary run of the test takes just the documents that once exposed a bug. `per_type` is how many files of each type to take, or `all`, eg: just test-fuzz-incoming all. `dir` defaults to a clone, beside this folder, of https://github.com/social-web-foundation/activitypub-fuzz-data
test-fuzz-incoming per_type="4" dir=(justfile_directory() + "/../activitypub-fuzz-data"):
	#!/usr/bin/env bash
	set -euo pipefail
	[ -d "{{dir}}" ] || { echo "No folder {{dir}}: clone https://github.com/social-web-foundation/activitypub-fuzz-data there, or pass another folder as the second argument" >&2; exit 1; }
	AP_FUZZ_DIR="{{dir}}" AP_FUZZ_PER_TYPE="{{per_type}}" just test forks/activity_pub/test/activity_pub/fuzz/incoming_fuzz_test.exs

test-federation-lib *args=ap_lib: services _test-dance-positions
	just test_run {{args}}

test-federation-integration-only *args=ap_integration: services _test-dance-positions
	just test_run {{args}}

test-federation-boundaries *args=ap_boundaries: services _test-dance-positions
	just test_run {{args}}

test-federation-integration *args=federation_others_excludes: services _test-dance-positions
	just test_run {{args}}

# dance DB reset is now periodic, not per-run (per-test `clean_slate` + `reset_caches` handle intra-run isolation); run `just test-federation-dance-reset` (or `just _test-db-dance-reset`) periodically / after an interrupted run
test-federation-dance *args=ap_ext: services _test-dance-positions
	ENABLE_RATE_LIMIT=no TEST_INSTANCE=yes HOSTNAME=localhost PUBLIC_PORT=4000 just test_run {{args}} --only test_instance --exclude rate_limit
	just _test-dance-positions

# The dance with the second instance on an internationalized domain (bücher.localhost, as its A-label), to check federation with IDN hosts. Needs this line in /etc/hosts once: 127.0.0.1 xn--bcher-kva.localhost
test-federation-dance-idn *args=ap_ext: services _test-dance-positions
	ENABLE_RATE_LIMIT=no TEST_INSTANCE=yes HOSTNAME=localhost PUBLIC_PORT=4000 TEST_INSTANCE_HOSTNAME=xn--bcher-kva.localhost TEST_INSTANCE_URL_PORT=4002 just test_run {{args}} --only test_instance
	just _test-dance-positions

# note: also includes oauth
test-federation-dance-unsigned *args='': services _test-dance-positions
	ENABLE_RATE_LIMIT=no ACCEPT_UNSIGNED_ACTIVITIES=1 TEST_INSTANCE=yes UNTANGLE_TO_IO=1 HOSTNAME=localhost PUBLIC_PORT=4000 just test_run {{args}} --only test_instance
	just _test-dance-positions

# The whole bonfire_open_id suite bar the dance tests (those are `test-openid-dance`). It needs its own runner because its `ConnCase` tags every web test `:ui`: `test-backend` drops those with `--exclude ui` and `test-ui` never loads the extension, so neither suite covers them. The Mastodon API tests live here too and are excluded by default everywhere else, so they are re-included.
test-openid *args=open_id_ext: services
	just test_run {{args}} --include masto_api --include masto_api_coverage `just test_default_excludes`

# every openid bucket, continuing past a failing one so a red dance run cannot hide a red web run (and vice versa).
# NOTE: the dance bucket leaves the build compiled with `sql_sandbox: false`, so a second local run in a row fails to boot the web bucket. `just mix deps.clean bonfire --build` clears it. CI jobs start fresh, so it only bites locally.
test-openid-all:
    #!/usr/bin/env bash
    set +e
    EXIT_CODE_SUM=0

    just test-openid
    EXIT_CODE_SUM=$((EXIT_CODE_SUM+$?))

    just test-openid-dance
    EXIT_CODE_SUM=$((EXIT_CODE_SUM+$?))

    if [ $EXIT_CODE_SUM -ne 0 ]; then
        echo "❌ $EXIT_CODE_SUM openid test buckets failed"
        exit 1
    else
        echo "✅ All openid tests passed"
        exit 0
    fi

test-openid-dance *args=open_id_ext: services _test-dance-positions
	ENABLE_RATE_LIMIT=no TEST_INSTANCE=yes UNTANGLE_TO_IO=1 HOSTNAME=localhost PUBLIC_PORT=4000 just test_run {{args}} --only test_instance
	just _test-dance-positions

# reset the dance DBs for the federation dance suite (use periodically / after interrupted runs)
test-federation-dance-db-reset: _test-db-dance-reset

# test-boostomatic-dance *args='extensions/boostomatic/test': _test-dance-positions _test-db-dance-reset
# 	TEST_INSTANCE=yes HOSTNAME=localhost PUBLIC_PORT=4000 just test_run --only live_federation {{args}} 
# 	just _test-dance-positions

# Clears the compiled `bonfire` app from the test build, so the next run recompiles it with its own `:sql_sandbox` (see config/test.exs). It holds the `test-run` lock, so it waits for any running test run instead of deleting the build under it. Call it only outside a `test_run` (as a dependency, or after one), never from inside the lock.
_test-dance-positions:
	# TEST_INSTANCE=yes MIX_ENV=test just mix deps.clean bonfire --build
	# replaced: it ran outside the `test-run` lock, so it could wipe `_build/test/lib/bonfire/` while another run compiled or tested (the "router_reverse.ex missing" compile flake)
	just with-lock test-run env TEST_INSTANCE=yes MIX_ENV=test just mix deps.clean bonfire --build

# Live interop of bonfire_fasp (client role) with fasp_ruby's debug_fasp, which has to be running already with RAILS_ENV=test. Needs FASP_LIVE_URL (eg. http://localhost:3100) and FASP_LIVE_RUNNER (a command prefix that runs a Ruby snippet in debug_fasp, see the moduledoc of extensions/bonfire_fasp/test/live/debug_fasp_test.exs). FEDERATE=yes makes the test env use the real HTTP adapter instead of Tesla.Mock, and the test server is on at `localhost:4000` (no SQL sandbox, so what a test creates stays in the test database: the tests clean up after themselves).
test-fasp-live *args='extensions/bonfire_fasp/test/live': services
	#!/usr/bin/env bash
	set -euo pipefail
	# FASP_LIVE_URL and FASP_LIVE_RUNNER default to the local rms_fasp (see the top of this file); for debug_fasp's tests set them to its URL and runner, see extensions/bonfire_fasp/test/live/debug_fasp_test.exs
	: "${FASP_LIVE_URL:?}" "${FASP_LIVE_RUNNER:?}"
	# the server is on (PHX_SERVER, as for test-rate-limit), so a provider can fetch an object and a file of this instance on localhost:4000
	# the port has to be free before anything is started or removed at the provider: a `just dev` on it would make the run fail with `:eaddrinuse`, after the provider's row of this base URL (the dev instance's registration) had been removed
	port="${SERVER_PORT:-4000}"
	if holder=$(lsof -nP -iTCP:"$port" -sTCP:LISTEN 2> /dev/null | awk 'NR>1 {print "pid " $2 " (" $1 ")"; exit}') && [ -n "$holder" ]; then
		echo "port $port is held by $holder: stop it (eg. a running 'just dev') before 'just test-fasp-live'. Nothing was started or removed."
		exit 1
	fi
	# the build is compiled with `:sql_sandbox` off here, and on for the other tests: the whole sequence (clear, run, clear again) holds the `test-run` lock, so no other run sees the other mode
	just _with-fasp-provider "http://localhost:4000/fasp/client" 'just with-lock test-run just _test-fasp-live-locked {{args}}'

# The body of `test-fasp-live`, always called under the `test-run` lock (nested `with-lock` calls of its children pass). The second clear is an EXIT trap, so it runs when the tests fail too, and the exit status is the tests'.
_test-fasp-live-locked *args='':
	#!/usr/bin/env bash
	set -euo pipefail
	trap 'just _test-dance-positions' EXIT
	just _test-dance-positions
	# SERVER_IP=:: listens on IPv6 too (and IPv4): a Ruby provider resolves `localhost` to ::1 first and does not fall back to 127.0.0.1
	# the provider's `host:port` is allowed for the server's own requests too (the provider's signing key is fetched by a server process, which the tests' per-process allowlist doesn't reach)
	FEDERATE=yes PHX_SERVER=yes TEST_INSTANCE=yes HOSTNAME=localhost PUBLIC_PORT=4000 SERVER_IP=:: SSRF_ALLOW_HOSTS="{{FASP_LIVE_HOSTPORT}}" just test_run {{args}} --only live_fasp

# Run rate limit tests (requires a running server on port 4000)
test-rate-limit *args='': services 
	ENABLE_RATE_LIMIT=yes TEST_INSTANCE=yes PHX_SERVER=yes HOSTNAME=localhost PUBLIC_PORT=4000 just test_run --only rate_limit {{args}} 

# Run the tests tagged `:without_postgis` (skipped in other runs) in a throwaway Postgres without PostGIS, where the app's user isn't a superuser, as on most managed hosts. Needs docker, and mix running on the host. Any path can be given, but only tests with that tag run.
test-without-postgis *args='extensions/bonfire_geolocate/test/without_postgis_test.exs':
	#!/usr/bin/env bash
	set -euo pipefail
	container="bonfire-test-without-postgis-$$"
	# the database is kept in memory, on a free port, so it can't touch the dev and test databases
	docker run --rm -d --name "$container" --tmpfs /var/lib/postgresql/data -e POSTGRES_PASSWORD=postgres -p 127.0.0.1::5432 "${PLAIN_POSTGRES_IMAGE:-postgres:17-alpine}" -c fsync=off > /dev/null
	trap 'docker stop "$container" > /dev/null' EXIT
	# over TCP, because the image first runs a temporary server that only listens on a socket
	for _ in $(seq 1 60); do
		docker exec "$container" pg_isready -q -h 127.0.0.1 && break
		sleep 0.5
	done
	docker exec "$container" psql -q -U postgres -v ON_ERROR_STOP=1 -c "CREATE ROLE bonfire LOGIN PASSWORD 'bonfire'" -c "CREATE DATABASE bonfire_without_postgis OWNER bonfire"
	address=$(docker port "$container" 5432/tcp | head -n 1)
	export DATABASE_URL="ecto://bonfire:bonfire@$address/bonfire_without_postgis"
	TEST_WITHOUT_POSTGIS=yes just test_run {{args}} --only without_postgis

# NOTE: OBAN_TESTING=inline so ingest finishes before the inbox answers: without it the endpoint stores the activity, queues the local creation, and a test asserting right then sees an AP object with no pointer and reports a bug that is not there
test-federation-live-DRAGONS *args='':
	# just mix deps.clean bonfire --build
	# replaced: it ran outside the `test-run` lock, and in the default MIX_ENV (dev, from .env), so it wiped the dev build (under a running `just dev`) and never the test build that the run below compiles with `PHX_SERVER=yes` (`:sql_sandbox` false)
	just _test-dance-positions
	TUNNELED_CMD="OBAN_TESTING=inline just test_run --only live_federation {{args}}" just _with-bore-tunnel "${BORE_PORT:-1}"
	# just mix deps.clean bonfire --build
	# replaced, for the same reason as the first one
	just _test-dance-positions

# The dance with both instances tunnelled (`TUNNELED=yes`), for a dance test with a third party that has to reach them over the internet but needs no account of anyone's, eg. the Fedify CLI's ephemeral inbox (such a test skips itself without the tunnels). The bore ports are `BORE_PORT` (default 1) and `BORE_PORT2` (default 2).
test-federation-dance-tunneled *args=ap_ext: services _test-dance-positions
	just _with-federate-tunneled "${BORE_PORT:-1}" "${BORE_PORT2:-2}" dance "OBAN_TESTING=inline just test_run {{args}} --only test_instance"
	just _test-dance-positions

# Live federation tests with the dance's two instances, both tunnelled so real remotes can reach either: for a test with three parties (a dance test tagged `:live_federation`, eg. a reply from the second instance forwarded to a real server). The bore ports are `BORE_PORT` (default 1) and `BORE_PORT2` (default 2).
test-federation-live-dance-DRAGONS *args='': services _test-dance-positions
	just _with-federate-tunneled "${BORE_PORT:-1}" "${BORE_PORT2:-2}" dance "OBAN_TESTING=inline just test_run --only live_federation {{args}}"
	just _test-dance-positions

# Run live email sending tests. Set LIVE_TEST_SEND_EMAILS=true LIVE_TEST_EMAIL_ENCRYPTED=enc@proton.me LIVE_TEST_EMAIL_PLAIN=plain@gmail.com
test-live-DRAGONS *args='extensions/bonfire_mailer/test/pgp/pgp_live_test.exs':
	LIVE_TEST_SEND_EMAILS=true just test_run --only live_federation {{args}}

load_testing: services
	TEST_INSTANCE=yes just mix bonfire.load_testing

# dev-test-watch: services ## Run tests
# 	just docker-compose run --service-ports -e MIX_ENV=test web iex -S mix phx.server

# Create or reset the test DB
test-db-reset: services db-pre-migrations 
	{{ if WITH_DOCKER == "total" { "just docker-compose run -e MIX_ENV=test web mix ecto.drop --force" } else { "MIX_ENV=test just mix ecto.drop --force" } }}

test-db-reset-all: services db-pre-migrations test-db-reset _test-db-server-reset _test-db-dance-reset

# Reset the DB used by UNSANDBOXED test runs (browser/UI tests, live-federation, a test-env dev server, anything with PHX_SERVER=yes). 
# Note: needs PHX_SERVER=yes to resolve the same DB name, which flips :sql_sandbox, so it can hit the compile-env mismatch if the build is currently in plain-test mode (run `just mix deps.clean bonfire --build` first if so).
_test-db-server-reset: services db-pre-migrations
	{{ if WITH_DOCKER == "total" { "just docker-compose run -e MIX_ENV=test -e PHX_SERVER=yes web mix ecto.drop --force" } else { "PHX_SERVER=yes MIX_ENV=test just mix ecto.drop --force" } }}

_test-db-dance-reset: services db-pre-migrations
	{{ if WITH_DOCKER == "total" { "just docker-compose run -e MIX_ENV=test -e TEST_INSTANCE=yes web mix ecto.drop --force -r Bonfire.Common.TestInstanceRepo" } else { "TEST_INSTANCE=yes MIX_ENV=test just mix ecto.drop --force -r Bonfire.Common.TestInstanceRepo" } }}
	{{ if WITH_DOCKER == "total" { "just docker-compose run -e MIX_ENV=test -e TEST_INSTANCE=yes web mix ecto.reset" } else { "TEST_INSTANCE=yes MIX_ENV=test just mix ecto.reset" } }}
# TEST_INSTANCE=yes {{ if WITH_DOCKER == "total" { "just docker-compose run -e MIX_ENV=test web mix ecto.drop --force" } else { "MIX_ENV=test just mix ecto.drop --force" } }}
# TEST_INSTANCE=yes {{ if WITH_DOCKER == "total" { "just docker-compose run -e MIX_ENV=test web mix ecto.drop --force -r Bonfire.Common.TestInstanceRepo" } else { "MIX_ENV=test just mix ecto.drop --force -r Bonfire.Common.TestInstanceRepo" } }}

test_convert_path path:
	#!/usr/bin/env bash
	input="{{path}}"
	
	if [[ "$input" =~ ^https:// ]]; then
		# Extract the path and line number
		if [[ "$input" =~ https://github.com/[^/]+/([^/]+)/blob/main/([^#]+)#L([0-9]+) ]]; then
			extension="${BASH_REMATCH[1]}"
			path="${BASH_REMATCH[2]}"
			line="${BASH_REMATCH[3]}"
		elif [[ "$input" =~ [^/]+/([^/]+)/blob/main/([^#]+)#L([0-9]+) ]]; then
			extension="${BASH_REMATCH[1]}"
			path="${BASH_REMATCH[2]}"
			line="${BASH_REMATCH[3]}"
		elif [[ "$input" =~ ([^#]+)#L([0-9]+) ]]; then
			path="${BASH_REMATCH[1]}"
			line="${BASH_REMATCH[2]}"
			extension=$(echo "$path" | cut -d'/' -f1)
		elif [[ "$input" =~ ([^:]+):([0-9]+) ]]; then
			path="${BASH_REMATCH[1]}"
			line="${BASH_REMATCH[2]}"
			extension=$(echo "$path" | cut -d'/' -f1)
		else
			# Invalid input, just return it
			echo "$input"
			exit 1
		fi

		# Remove 'blob/main/' if present
		path="${path/blob\/main\//}"

		# Ensure there is no duplicate "extensions/" prefix and handle any extension
		if [[ "$path" =~ ^extensions/ ]]; then
			echo "${path}:${line}"
		elif [[ "$path" =~ ^${extension}/ ]]; then
			echo "extensions/${path}:${line}"
		else
			echo "extensions/${extension}/${path}:${line}"
		fi
	else
		# just return it
		echo "$input"
	fi


#### RELEASE RELATED COMMANDS (Docker-specific for now) ####
_rel_init:
	MIX_ENV=prod just _pre_init

rel-config: config _rel_init _rel-prepare

# copy current flavour's config, without using symlinks
@_rel-config-prepare: config_follow_symlinks
# rm -rf data/config
# mkdir -p data
# cp -rfL config/ data/config
# TODO: ^ no need anymore thanks to config_follow_symlinks?
#	rm -rf flavours/*/config/*/dev
#	cp -rfL $FLAVOUR_PATH/* data/current_flavour/
# cp -rfL extensions/bonfire/deps.* data/current_flavour/ || cp -rfL deps/bonfire/deps.* data/current_flavour/ || echo "Could not copy the deps definitions from the bonfire dep"

# copy current flavour's config, without using symlinks
@_rel-prepare: _rel-config-prepare
	mkdir -p extensions/
	mkdir -p forks/
	mkdir -p deps/
	mkdir -p data/uploads/
	mkdir -p data/null/
# touch data/current_flavour/deps.path

# Build the Docker image (with no caching)
rel-rebuild:
	just rel-build {{CLONES_EXTENSIONS_PATH}} --no-cache

# Build the Docker image (NOT including changes to local clones)
rel-build *ARGS="":
	@echo "Please note that the build will not include any changes in clones that haven't been committed and pushed, you may want to run just contrib-release first."
	@just rel-build-with-opts remote {{ ARGS }}

# Packs the release that `rel-build` made into `_build/prod/rel/bonfire-<FLAVOUR>-<ARCH>-<distro>-<distro_version>.tar.gz`, the file a GitHub Release gets (eg. `just rel-tarball debian bookworm`)
rel-tarball distro distro_version:
	cd _build/prod/rel && tar -czvf bonfire-{{FLAVOUR}}-{{ARCH}}-{{distro}}-{{distro_version}}.tar.gz bonfire

rel-build-with-clones *ARGS="":
	@echo "Please note that the build will include changes in clones that haven't been committed and pushed."
	@just rel-build-with-opts local {{ ARGS }}

# Build the release
rel-build-with-opts USE_EXT *ARGS="":
	@just {{ if WITH_DOCKER != "no" {"rel-build-docker"} else {"rel-build-OTP"} }} {{ USE_EXT }} {{ ARGS }}

# Build the OTP release
rel-build-OTP USE_EXT="local" *ARGS="": _rel_init _rel-prepare
	WITH_DOCKER=no just _rel-build-OTP {{ USE_EXT }} {{ ARGS }}

_rel-build-OTP USE_EXT="local" *ARGS="":
	just _rel-compile-OTP {{ USE_EXT }} {{ ARGS }}
	just _rel-compile-assets {{ USE_EXT }}
	just _rel-release-OTP {{ USE_EXT }}

_rel-compile-OTP USE_EXT="local" *ARGS="":
	just rel-mix {{ USE_EXT }} "compile --return-errors {{ ARGS }}"

#git checkout HEAD -- "config/current_flavour/assets/hooks/*"
_rel-compile-assets USE_EXT="local" ARGS="":
	-rm -rf priv/static
	yarn -v || npm install -g corepack
	just prepare-flavour-theme
	just js-ext-deps
	just rel-mix {{ USE_EXT }} bonfire.gen_tailwind_sources
	cd ./assets && yarn && yarn build && cd ..
	just js-ext-build
	@if [ -d "extensions/$FLAVOUR/priv/static" ]; then cp -R "extensions/$FLAVOUR/priv/static/." priv/static/; elif [ -d "deps/$FLAVOUR/priv/static" ]; then cp -R "deps/$FLAVOUR/priv/static/." priv/static/; else echo "No flavour static assets found for $FLAVOUR"; fi
	just rel-mix {{ USE_EXT }} phx.digest {{ ARGS }}

_rel-release-OTP USE_EXT="local" ARGS="": 
	just rel-mix {{ USE_EXT }} release {{ ARGS }}

rel-mix USE_EXT="local" ARGS="":
	@echo {{ ARGS }}
	@MIX_ENV=prod CI=true just {{ if USE_EXT=="remote" {"mix-remote"} else {"mix"} }} {{ ARGS }}

# Build the Docker image
@rel-build-docker USE_EXT="local" *ARGS="": _rel_init _rel-prepare assets-prepare
	just docker-cmd just rel-build-path {{ if USE_EXT=="remote" {"data/null"} else {CLONES_EXTENSIONS_PATH} }} {{ ARGS }} 

rel-build-path CLONES_PATH_TO_COPY *ARGS="":
	@echo "Building $APP_NAME with flavour $FLAVOUR for arch {{ARCH}} with image $ELIXIR_DOCKER_IMAGE."
	@MIX_ENV=prod docker build {{ ARGS }} --progress=plain \
		--build-arg FLAVOUR=$FLAVOUR \
		--build-arg WITH_IMAGE_VIX=$WITH_IMAGE_VIX \
		--build-arg WITH_LV_NATIVE=$WITH_LV_NATIVE \
		--build-arg WITH_AI=$WITH_AI \
		--build-arg ALPINE_VERSION=$ALPINE_VERSION \
		--build-arg ELIXIR_DOCKER_IMAGE=$ELIXIR_DOCKER_IMAGE \
		--build-arg RUSTLER_BUILD_ALL=$RUSTLER_BUILD_ALL \
		--build-arg CLONES_PATH_TO_COPY={{ CLONES_PATH_TO_COPY }} \
		-t $APP_DOCKER_REPO:release-$FLAVOUR-$APP_VSN-$APP_BUILD-{{ARCH}}  \
		-f $APP_REL_DOCKERFILE .
	@echo Build complete, tagged as: $APP_DOCKER_REPO:release-$FLAVOUR-$APP_VSN-$APP_BUILD-{{ARCH}}
	@echo "Remember to run just rel-tag or just rel-push"


# Add latest tag to last build
@rel-tag label='latest':
	just rel-tag-commit $APP_BUILD {{label}}

@rel-tag-commit build label='latest': 
	just rel-tag-version-commit $APP_VSN {{build}} {{label}}

@rel-tag-version version label='latest':
	just rel-tag-version-commit {{version}} $APP_BUILD {{label}}

@rel-tag-version-commit version build label='latest': _rel_init
	just rel-tag-version-commit-flavour {{version}} {{build}} $FLAVOUR {{label}}

@rel-tag-version-commit-flavour version build flavour label='latest': _rel_init
	docker tag $APP_DOCKER_REPO:release-{{flavour}}-{{version}}-{{build}}-{{ARCH}} $APP_DOCKER_REPO:{{label}}-{{flavour}}-{{ARCH}}
	docker tag $APP_DOCKER_REPO:release-{{flavour}}-{{version}}-{{build}}-{{ARCH}} $APP_DOCKER_REPO_ALT:release-{{flavour}}-{{version}}-{{build}}-{{ARCH}}
	docker tag $APP_DOCKER_REPO:release-{{flavour}}-{{version}}-{{build}}-{{ARCH}} $APP_DOCKER_REPO_ALT:{{label}}-{{flavour}}-{{ARCH}}

# Add latest tag to last build and push to Docker Hub
rel-push label='latest':
	@just rel-tag {{label}}
	@echo just rel-push-only $APP_BUILD {{label}}
	@just rel-push-only $APP_BUILD {{label}}

rel-push-only build label='latest':
	just rel-push-only-version $APP_VSN {{build}}

rel-push-only-version version build label='latest':
	@echo "Pushing to $APP_DOCKER_REPO"
	@docker login && docker push $APP_DOCKER_REPO:release-$FLAVOUR-{{version}}-{{build}}-{{ARCH}} && docker push $APP_DOCKER_REPO:{{label}}-$FLAVOUR-{{ARCH}}
# @just rel-push-only-alt {{build}} {{label}}

rel-push-only-alt build label='latest':
	@echo $GITHUB_TOKEN | docker login ghcr.io -u $GITHUB_USER --password-stdin
	@echo "Pushing to $APP_DOCKER_REPO_ALT"
	@docker push $APP_DOCKER_REPO_ALT:release-$FLAVOUR-$APP_VSN-{{build}}-{{ARCH}} && docker push $APP_DOCKER_REPO_ALT:{{label}}-$FLAVOUR-{{ARCH}}

# Run the app in Docker & starts a new `iex` console
rel-run services="proxy db search": _rel_init docker-stop-web  
	just rel-services "{{services}}"
	echo Run with Docker based on image $APP_DOCKER_IMAGE
	@just rel-docker-compose run --name $WEB_CONTAINER --service-ports --rm web bin/bonfire start_iex

# Run the app in Docker, and keep running in the background
rel-run-bg services="proxy db search": _rel_init docker-stop-web
	just rel-services "{{services}}"
	@just rel-docker-compose up -d

# Stop the running release
rel-stop:
	@just rel-docker-compose stop

rel-update: update-repo-pull
	@just rel-docker-compose pull
	@echo Remember to run migrations on your DB...

rel-logs:
	@just rel-docker-compose logs --follow

# Stop the running release
rel-down: rel-stop
	@just rel-docker-compose down

# Runs a the app container and opens a simple shell inside of the container, useful to explore the image
rel-shell services="proxy db search": _rel_init docker-stop-web
	just rel-services "{{services}}"
	@just rel-docker-compose run --name $WEB_CONTAINER --service-ports --rm web /bin/bash

# Runs a simple shell inside of the running app container, useful to explore the image
rel-shell-bg services="proxy db search": _rel_init 
	just rel-services "{{services}}"
	@just rel-docker-compose exec web /bin/bash

# Runs a simple shell inside of the DB container, useful to explore the image
rel-db-shell-bg: _rel_init 
	just rel-services db
	@just rel-docker-compose exec db /bin/bash

rel-db-dump: _rel_init 
	just rel-services db
	just _db-dump $APP_REL_DOCKERCOMPOSE "-p $APP_REL_CONTAINER"

rel-db-restore: _rel_init 
	just rel-services db
	cat $file | docker exec -i bonfire_release_db_1 /bin/bash -c "PGPASSWORD=$POSTGRES_PASSWORD psql -U $POSTGRES_USER $POSTGRES_DB"

# Asks before going on, for use in other recipes: `just _confirm` after printing what is about to happen. Anything but yes stops the calling recipe
[confirm("Go ahead? [y/N]")]
_confirm:

# Shows a SQL file, then on confirmation runs it over ssh in the database of an instance deployed with abra, saving the output as `<file>.out`. Eg. `just remote-db-sql file.sql`, or `just remote-db-sql file.sql root@example.com my_stack`
remote-db-sql file ssh_host stack:
	@cat "$file"
	@echo "^ Will run the above on $ssh_host ($stack) and log output to $file.out" && just _confirm
	ssh $ssh_host "docker exec -i \$(docker ps -qf 'name=^{{stack}}_db\.') psql -U postgres -d bonfire_db -v ON_ERROR_STOP=1" < "$file" 2>&1 | tee "$file.out"

rel-services services="db search":
	{{ if WITH_DOCKER != "no" { "echo Starting docker services to run in the background: $services && just _start-services rel-docker-compose \"$services\"" } else {""} }}

rel-docker-compose *args:
	just docker-compose -p $APP_REL_CONTAINER -f $APP_REL_DOCKERCOMPOSE {{args}}

#### DOCKER-SPECIFIC COMMANDS ####

# Start background docker services (eg. db and search backends).
@services services="db search":
	{{ if MIX_ENV == "prod" { "just rel-services \"$services\"" } else { "just dev-services \"$services\"" } }}

@dev-services services="db search":
	{{ if WITH_DOCKER != "no" { "(echo Starting docker services to run in the background: $services && just _start-services docker-compose \"$services\") || echo \"WARNING: You may want to make sure the docker daemon is started or run 'colima start' first.\"" } else { "just nix-services \"$services\"" } }}

# Start docker services via the given compose recipe (docker-compose or rel-docker-compose), using SEARCH_ADAPTER env to choose between meili and sonic when "search" is in the list, and DB_ADAPTER env to choose between postgres and yugabyte when "db" is in the list
_start-services compose="docker-compose" services="db search":
	#!/usr/bin/env bash
	set -euo pipefail
	other=""
	search_profile=""
	for svc in {{services}}; do
	  if [ "$svc" = "db" ] && [ "{{ DB_ADAPTER }}" = "yugabyte" ]; then
	    # the yugabyte service is aliased as db, so it replaces postgres
	    # on Linux, docker would create a missing bind-mount dir as root, which the image's yugabyte user can't write to
	    mkdir -p data/yugabyte/dev && chmod 777 data/yugabyte/dev
	    just {{compose}} --profile yugabyte up -d --wait yugabyte || { just {{compose}} --profile yugabyte logs --tail 50 yugabyte; exit 1; }
	  elif [ "$svc" = "search" ]; then
	    adapter="${SEARCH_ADAPTER:-sonic}"
	    if [ "$adapter" = "meili" ] || [ "$adapter" = "sonic" ]; then
	      search_profile="$adapter"
	    fi
	  else
	    # the proxy bind-mounts a Caddyfile from config/deploy/, which must exist or Docker creates an empty directory at the mount path
	    if [ "$svc" = "proxy" ]; then
	      just _deploy-config Caddyfile2
	      just _deploy-config Caddyfile2-https
	    fi
	    # the postgres entrypoint renders config/deploy/postgres.conf.tmpl, and fails if it's missing
	    if [ "$svc" = "db" ]; then
	      just _deploy-config postgres.conf.tmpl
	    fi
	    other="$other $svc"
	  fi
	done
	if [ -n "$search_profile" ]; then
	  # sonic bind-mounts config/deploy/sonic.cfg, for the same reason as the proxy. The password comes from the
	  # SONIC_CHANNEL__AUTH_PASSWORD env var, so the template intentionally omits auth_password.
	  if [ "$search_profile" = "sonic" ]; then
	    just _deploy-config sonic.cfg
	  fi
	  # Use --profile to enable the right search service, but name it explicitly so
	  # docker-compose doesn't start unrelated services (e.g. web) that share the profile
	  search_svc=$([ "$search_profile" = "sonic" ] && echo "sonic" || echo "search")
	  just {{compose}} --profile "$search_profile" up -d $other $search_svc
	elif [ -n "$other" ]; then
	  # a bare `up -d` would start every service (incl. web)
	  just {{compose}} up -d $other
	fi

# Build the docker image
@build: 
	mkdir -p deps
	{{ if WITH_DOCKER != "no" { "just docker-compose pull || echo Oops, could not download the Docker images!" } else { "just mix hex_setup" } }}
	{{ if WITH_DOCKER == "total" { "just docker-compose build" } else { "echo ." } }}

# Build the docker image
rebuild: 
	{{ if WITH_DOCKER != "no" { "mkdir -p deps && just docker-compose build --no-cache" } else { "echo Skip building container..." } }}

_db-dump docker_compose compose_args="": 
	-mv data/db_dump.sql data/db_dump.archive.sql
	just _db-shell {{docker_compose}} pg_dump {{compose_args}} " > data/db_dump.sql"

_db-shell docker_compose cmd="psql" compose_args="" extra_args="": 
	just docker-compose -f {{docker_compose}} {{compose_args}} exec --user $POSTGRES_USER db /bin/bash -c "PGPASSWORD=$POSTGRES_PASSWORD {{cmd}} --username $POSTGRES_USER" {{extra_args}}

# Run a specific command in the container (if used), eg: `just cmd messclt` or `just cmd time` or `just cmd "echo hello"`
@cmd *args='':  
	{{ if WITH_DOCKER == "total" { "echo Run $args in docker && just docker-stop-web && just docker-compose run --name $WEB_CONTAINER --service-ports web $args" } else {" echo Run $args && $args"} }}

cwd *args:
	cd {{invocation_directory()}}; {{args}}

cwd-test *args:
	cd {{invocation_directory()}}; MIX_ENV=test just test_run {{args}}

# Open the shell of the web container, in dev mode
shell:
	just cmd bash

@docker-stop-web:
	-docker stop $WEB_CONTAINER
	-docker rm $WEB_CONTAINER 

@docker *args='':
	just docker-cmd docker {{args}}

docker-cmd cmd="docker" *args='':
	#!/usr/bin/env bash
	export $(just docker-build-env | xargs)
	echo $ELIXIR_DOCKER_IMAGE
	{{cmd}} {{args}}

# Prints the Docker build settings for `arch` (eg. `ARCH=arm32v7 just docker-cmd …`, or CI's `arch` input) as KEY=VALUE lines: every version in .tool-versions as <TOOL>_VERSION (ELIXIR_VERSION without its `-otp-NN` suffix), then ELIXIR_DOCKER_IMAGE (arm32v7 takes the arm32v7/elixir image, which tags only the OTP major; the others hexpm's, which tags the full Erlang and Alpine versions) and RUSTLER_BUILD_ALL (true on arm32v7, which gets no precompiled NIFs). `docker-cmd` exports them, CI appends them to $GITHUB_ENV
docker-build-env arch=ARCH:
	#!/usr/bin/env bash
	set -euo pipefail
	tool_vars=$(./tool-versions-to-env.sh 3 | xargs)
	export $tool_vars
	ELIXIR_VERSION="${ELIXIR_VERSION%%-otp-*}"
	RUSTLER_BUILD_ALL=""
	if [ "{{arch}}" = "arm32v7" ]; then
		ELIXIR_DOCKER_IMAGE="arm32v7/elixir:${ELIXIR_VERSION}-otp-${ERLANG_VERSION%%.*}-alpine"
		RUSTLER_BUILD_ALL="true"
	else
		ELIXIR_DOCKER_IMAGE="hexpm/elixir:${ELIXIR_VERSION}-erlang-${ERLANG_VERSION}-alpine-${ALPINE_VERSION}"
	fi
	for name in $(printf '%s\n' $tool_vars | cut -d= -f1) ELIXIR_DOCKER_IMAGE RUSTLER_BUILD_ALL; do
		echo "$name=${!name}"
	done

# Prints the version of the newest stable (not draft, not pre-release) GitHub Release of `repo` (`org/repo`), without the `v` of its tag, eg. `1.1.2`. Needs `gh`, with `GH_TOKEN` set in CI. Fails when gh fails or finds no stable release, so CI does not publish an empty version. CI publishes it as docs.bonfirenetworks.org/VERSION, which only instances older than `Bonfire.Common.ReleaseCheck` read; those can't filter by stage, so they are only told about stable releases. Example: `just latest-stable-version bonfire-networks/bonfire-app`
latest-stable-version repo:
	#!/usr/bin/env bash
	set -euo pipefail
	version=$(gh release list --repo '{{repo}}' --exclude-drafts --exclude-pre-releases --limit 1 --json tagName --jq '.[0].tagName // "" | ltrimstr("v")')
	[ -n "$version" ] || { echo "No stable release found in {{repo}}" >&2; exit 1; }
	echo "$version"

# Prints the Docker tags of a release as KEY=VALUE lines (CI appends them to $GITHUB_OUTPUT):
# - tag_suffixes: the latest-* suffixes up to the stage of `version` (alpha < beta < rc < stable, from `-alpha`, `-beta` or `-rc` in it), highest first, after a `latest-<extra>` for each of `extra_suffixes`
# - tags_by_flavour: JSON of each flavour in `flavour_release_stage` (JSON of each flavour to its highest stage, see .github/workflows/flavours.yaml) to its tag prefixes: the suffixes up to the lower of the version's stage and the flavour's, then `version` itself
# - prerelease: false only for a stable version
# Fails on a stage it does not know. The reasons go to stderr. Example: `just release-tags 1.2.0-beta.1 '{"social": "stable", "coordination": "alpha"}' unstable`
release-tags version flavour_release_stage='{}' extra_suffixes='':
	#!/usr/bin/env bash
	set -euo pipefail
	stages=(alpha beta rc stable)
	suffixes=(latest-alpha latest-beta latest-rc latest)
	stage_index() {
		local i
		for i in "${!stages[@]}"; do
			[ "${stages[$i]}" = "$1" ] && echo "$i" && return
		done
		echo "Unknown release stage '$1' (expected one of: ${stages[*]})" >&2
		return 1
	}
	suffixes_up_to() {
		local tags=() i extra
		for extra in {{extra_suffixes}}; do tags+=("latest-$extra"); done
		for ((i = $1; i >= 0; i--)); do tags+=("${suffixes[$i]}"); done
		echo "${tags[*]}"
	}
	version='{{version}}'
	case "$version" in
		*-rc*) version_stage=rc ;;
		*-beta*) version_stage=beta ;;
		*-alpha*) version_stage=alpha ;;
		*) version_stage=stable ;;
	esac
	version_index=$(stage_index "$version_stage")
	[ "$version_stage" = stable ] && prerelease=false || prerelease=true
	tag_suffixes=$(suffixes_up_to "$version_index")
	tags_by_flavour='{}'
	while IFS=$'\t' read -r flavour flavour_stage; do
		flavour_index=$(stage_index "$flavour_stage")
		index=$(( flavour_index < version_index ? flavour_index : version_index ))
		flavour_tags="$(suffixes_up_to "$index") $version"
		echo "Flavour '$flavour' (stage $flavour_stage) gets tags '$flavour_tags'" >&2
		tags_by_flavour=$(jq -c --arg f "$flavour" --arg t "$flavour_tags" '. + {($f): $t}' <<< "$tags_by_flavour")
	done < <(jq -r 'to_entries[] | "\(.key)\t\(.value)"' <<< '{{flavour_release_stage}}')
	echo "Computed tag_suffixes='$tag_suffixes' prerelease='$prerelease' for version '$version' (stage $version_stage)" >&2
	echo "tag_suffixes=$tag_suffixes"
	echo "tags_by_flavour=$tags_by_flavour"
	echo "prerelease=$prerelease"

# Prints `true` when the version in mix.exs differs from the one at the commit `base`, or `base` has none (eg. it does not exist), else `false`
version-changed base='HEAD^':
	#!/usr/bin/env bash
	set -euo pipefail
	previous=$({ git show "{{base}}:mix.exs" 2>/dev/null || true; } | grep -m 1 'version:' | cut -d '"' -f2 || true)
	echo "Version {{APP_VSN}}, was '$previous' at {{base}}" >&2
	[ "$previous" = "{{APP_VSN}}" ] && echo false || echo true

# Prints what a release promotion publishes, as KEY=VALUE lines (CI appends them to $GITHUB_OUTPUT): `version` (default: the one in mix.exs), its tag `v<version>`, the commit that tag points at (fetched from origin), the version it is published as (`new_version`, or the same) and that one's tag, and display_version, set only when the two versions differ. Fails when the tag is missing, ie. step 1 (release.yaml) was not run for that version. Example: `just release-resolve 1.1.0-beta.29 1.1.0-rc.1`
release-resolve version='' new_version='':
	#!/usr/bin/env bash
	set -euo pipefail
	source_version='{{ if version == "" { APP_VSN } else { version } }}'
	target_version='{{new_version}}'
	target_version="${target_version:-$source_version}"
	tag="v$source_version"
	# the tag marks the commit the version's images were built from, so everything promoted is built from that commit, wherever main has moved on to
	git fetch -q --depth=1 origin "refs/tags/$tag:refs/tags/$tag" 2>/dev/null || git rev-parse -q --verify "refs/tags/$tag" > /dev/null || { echo "Tag $tag not found. Was step 1 (release.yaml) run for this version?" >&2; exit 1; }
	commit=$(git rev-parse "refs/tags/$tag^{commit}")
	echo "Promoting version '$source_version' (tag $tag, commit $commit) as '$target_version'" >&2
	echo "version=$source_version"
	echo "tag=$tag"
	echo "commit=$commit"
	echo "target_version=$target_version"
	echo "target_tag=v$target_version"
	echo "display_version=$([ "$target_version" != "$source_version" ] && echo "$target_version" || true)"

# Prints the Docker image name for each of the space-separated tag `prefixes` (eg. `latest-beta 1.2.0`) and `flavour`, one per line: `APP_DOCKER_REPO:<prefix>-<flavour>`, with `-<arch>` after it when `arch` is given (the per-arch images a multi-arch manifest combines)
docker-image-names prefixes flavour arch='':
	#!/usr/bin/env bash
	set -euo pipefail
	for prefix in {{prefixes}}; do
		echo "{{APP_DOCKER_REPO}}:$prefix-{{flavour}}{{ if arch == "" { "" } else { "-" + arch } }}"
	done

@docker-compose *args='':
	just docker compose {{args}}

@docker-stop:
	just docker compose stop

#### MISC COMMANDS ####

# Open an interactive console
@imix *args='': services
	just cmd iex -S mix {{args}}

# Run a specific mix command, eg: `just mix deps.get` or `just mix "deps.update needle"`
@mix *args='':
	echo % mix {{args}}
	{{ if MIX_ENV == "prod" { "just mix-maybe-prod $args" } else { "just cmd mix $args" } }}

# Run a one-off .exs script against the app, with it started so runtime registries (Needle.Tables, ExtensionBehaviour, config) are populated: `just script /tmp/probe.exs`
@script path *args='':
	just mix run {{path}} {{args}}

# Same but without starting the app, for probing compile-time state: `just script-no-start /tmp/probe.exs`
@script-no-start path *args='':
	just mix run --no-start {{path}} {{args}}

@mix-eval *args='':
	echo % mix eval "{{args}}"
	{{ if MIX_ENV == "prod" {"echo Skip"} else { 'mix eval "$args"' } }}

@mix-maybe-prod *args='':
	{{ if WITH_DOCKER != "no" { "echo Ignoring mix commands when using docker in prod" } else { "just mix-maybe-prod-pre-release $args" } }}

@mix-maybe-prod-pre-release *args='':
	{{ if path_exists("./_build/prod/rel/bonfire/bin/bonfire")=="true" { "echo 'Ignoring mix commands since we already have a prod release (delete _build/prod/rel/bonfire/bin/bonfire if you want to build a new release)'" } else { "just cmd mix $args" } }}

# Run a specific mix command, while ignoring any deps cloned into clones, eg: `just mix-remote deps.get` or `just mix-remote deps.update needle`
mix-remote *args='': 
	echo % WITH_CLONES=0 mix {{args}}
	{{ if WITH_DOCKER == "total" { "just docker-compose run -e WITH_CLONES=0 web mix $args" } else {"WITH_CLONES=0 mix $args"} }}

xref-dot:
	just mix xref graph --format dot --include-siblings
	(awk '{if (!a[$0]++ && $1 != "}") print}' extensions/*/xref_graph.dot; echo }) > docs/xref_graph.dot
	dot -Tsvg docs/xref_graph.dot -o docs/xref_graph.svg

db-schema-ecto-image image_format="svg":
	just db-schema-ecto dot && dot -T{{ image_format }} docs/db_schema_ecto_erd.dot -o docs/db_schema_ecto_erd.{{ image_format }} 

db-schema-ecto format="dot":
	just mix ecto.gen.erd --output-path=docs/db_schema_ecto_erd.{{ format }}

# Run a specific exh command, see https://github.com/rowlandcodes/exhelp
exh *args='':
	just cmd "exh -S mix {{args}}"

deps-licenses:
	@mkdir -p docs/DEPENDENCIES/
	just mix-remote licenses && mv DEPENDENCIES.md docs/DEPENDENCIES/$FLAVOUR.md

# Runs the Sobelow security checks over every extension (or one, eg. `just audit extensions/bonfire_files`), listing findings of medium confidence and up: pass `low` as second argument for all of them. Uses the escript, which doesn't boot our Mix project for each extension.
audit path='' threshold='medium':
	#!/usr/bin/env bash
	set -euo pipefail
	version=0.20.0
	export SOBELOW="$(elixir -e 'Mix.start(); IO.write(Mix.path_for(:escripts))')/sobelow" THRESHOLD="{{threshold}}"
	if ! "$SOBELOW" --version 2>/dev/null | grep -qF "$version"; then
		(cd /tmp && mix escript.install hex sobelow "$version" --force)
	fi
	if [ -n "{{path}}" ]; then echo "{{path}}/lib"; else ls -d extensions/*/lib; fi |
		xargs -P 4 -n 1 sh -c 'dir=$(dirname "$0"); out=$("$SOBELOW" --root "$dir" --no-router --private --threshold "$THRESHOLD" --format compact 2>&1); [ -z "$out" ] || printf "== %s\n%s\n" "$dir" "$out"'

# Runs the Credo checks that find likely bugs (the `bugs` config in .credo.exs) over the app and the extensions, or one path, eg. `just lint-bugs extensions/bonfire_common`
lint-bugs path='' *args='':
	just mix credo {{path}} --config-name bugs {{args}}

# Count CSS class patterns tracked by docs/topics/CSS_TOKENS_SIMPLIFICATION_PLAN.md (pass a pattern name to list matches)
css-audit *args='':
	./css-audit.sh {{args}}

bill-of-materials:
	just mix sbom.cyclonedx --only prod -f -o docs/bill-of-materials/{{FLAVOUR}}/server-deps.cdx.json
	cd extensions/bonfire_ui_common/assets 2>/dev/null || cd deps/bonfire_ui_common/assets && yarn dlx -q @cyclonedx/yarn-plugin-cyclonedx --prod -o ../../../docs/bill-of-materials/{{FLAVOUR}}/browser-deps.cdx.json

# Extract strings to-be-localised from the app and the path deps (extensions and forks in deps.path), writing each domain back where it is kept: the app's committed `priv/localisation/<domain>.po`, else the extension's own `priv/localisation/<domain>.pot`
localise-extract:
	#!/usr/bin/env bash
	set -euo pipefail
	# the sync puts every source in priv/localisation as a <domain>.pot, for gettext to merge into
	just localise-sync
	MIX_OS_DEPS_COMPILE_PARTITION_COUNT=1 just mix bonfire.localise.extract
	rm -rf extensions/bonfire_*/config/current_flavour/assets

# TODO: remove once `localise-extract` above has run for a while: the old umbrella-mode extract, which wrote every domain into the app's priv/localisation
# localise-extract-umbrella:
# 	#!/usr/bin/env bash
# 	set -euo pipefail
# 	shopt -s nullglob
# 	AS_UMBRELLA=1 just mix deps.get
# 	dir="priv/localisation"
# 	build="_build/${MIX_ENV:-dev}/lib"
# 	backup=$(mktemp -d)
# 	msgs() { grep -c '^msgid ' "$1" || true; }
# 	# gettext empties any .pot it finds no messages for, so only hand over domains in this build, and restore anything emptied regardless (`_build` can hold stale dirs from a previously built flavour)
# 	cp "$dir"/*.po "$backup/"
# 	for f in "$dir"/*.po; do
# 		if [ -d "$build/$(basename "$f" .po)" ]; then mv -- "$f" "${f%.po}.pot"; fi
# 	done
# 	AS_UMBRELLA=1 MIX_OS_DEPS_COMPILE_PARTITION_COUNT=1 just mix gettext.extract
# 	for f in "$dir"/*.pot; do mv -- "$f" "${f%.pot}.po"; done
# 	# an umbrella root compiles no lib/ of its own, so the app's own strings need a second, non-umbrella pass, with only its own catalogue handed over
# 	mv -- "$dir/bonfire.po" "$dir/bonfire.pot"
# 	just mix bonfire.localise.extract_app
# 	mv -- "$dir/bonfire.pot" "$dir/bonfire.po"
# 	for f in "$dir"/*.po; do
# 		b="$backup/$(basename "$f")"
# 		if [ -f "$b" ] && [ "$(msgs "$f")" -le 1 ] && [ "$(msgs "$b")" -gt 1 ]; then
# 			echo "Restoring $(basename "$f") (emptied: not in this flavour)"
# 			cp "$b" "$f"
# 		fi
# 	done
# 	rm -rf "$backup"
# 	rm -rf extensions/bonfire_*/config/current_flavour/assets

# Ensure transifex client is setup and configured, also updates the config with any new extensions
@localise-tx-setup:
	pip uninstall transifex-client || echo "skip cleanup"
	which tx || brew install transifex-cli || exit "You need to install transifex cli, you can for example use `mise install` or `brew install transifex-cli`"
	# TODO: remove, extension sources are now only in the app as the `.pot` the sync gathers, see the loop below
	# for po_file in priv/localisation/*.po; do resource=$(basename "$po_file" .po); tx add --organization bonfire --project bonfire --resource "$resource" --file-filter "priv/localisation/<lang>/LC_MESSAGES/$resource.po" --type PO "$po_file" || true; done
	just localise-sync
	# a resource for each domain with strings that has none yet: an existing section is never touched, as another header for the same domain would be a duplicate resource on Transifex
	for pot_file in priv/localisation/*.pot; do resource=$(basename "$pot_file" .pot); grep -q "^\[o:bonfire:p:bonfire:r:$resource\]" .tx/config && continue; grep -q '^msgid "[^"]' "$pot_file" || continue; tx add --organization bonfire --project bonfire --resource "$resource" --file-filter "priv/localisation/<lang>/LC_MESSAGES/$resource.po" --type PO "$pot_file" || true; done
	# point the resources of extension domains at the extensions, so a pull writes into each one's own repo
	just mix bonfire.localise.tx_config

# Pull translations from Transifex into the repo that keeps each domain: the app's own into `priv/localisation`, each path dep's into its own `priv/localisation` (as `.tx/config` says, see `mix bonfire.localise.tx_config`)
@localise-tx-pull lang='-a':
	tx pull --minimum-perc 5 -f {{lang}}
	# TODO: remove, as `localise-sync` now skips blocked locales and those with no translation
	# just localise-prune
	just localise-sync
	# after the sync, so the shares cover what the backend compiles
	just escript_common localise_coverage
	just mix deps.compile bonfire_common --force

# Gather the translations that extensions ship (in their `priv/localisation`) into the app's `priv/localisation`, where the Gettext backend compiles them, beside the app's own. Run it after a `.po` changes in an extension (eg. after a `git pull` there), as nothing else notices
localise-sync:
	LOCALISE_BLOCKED_LOCALES="{{localise_blocked_locales}}" just mix bonfire.localise.sync

# Locales that ex_cldr/CLDR cannot compile even when translated (no CLDR definition, or known ex_cldr bugs). Keep this list SMALL: only for locales that DO have translations but still break the build. Empty/untranslated locales are handled automatically below and do NOT need to be listed here. TODO: re-enable once fixed in ex_cldr or workaround found: (KeyError) Key :tg not found
localise_blocked_locales := "co kha kmr la lmo mi nv oc qu sm tg he"

# Remove locales that would break ex_cldr compilation: those with no actual translations
# (freshly-added on Transifex, otherwise gettext picks them up and ex_cldr fails with "Locale definition was not found"), plus an explicit blocklist of known unsupported locales.
localise-prune:
	#!/usr/bin/env bash
	set -euo pipefail
	
	# NOTE: should only rename es_AR-C to es_AR if we don't also have es_AR ^
	mkdir -p priv/localisation/es_AR/LC_MESSAGES/ && mv priv/localisation/es_AR-C/LC_MESSAGES/* priv/localisation/es_AR/LC_MESSAGES/ || echo "skipped"
	mkdir -p priv/localisation/es_AR_x_B/LC_MESSAGES/ && mv priv/localisation/es_AR-B/LC_MESSAGES/* priv/localisation/es_AR_x_B/LC_MESSAGES/ || echo "skipped"

	for lang in {{localise_blocked_locales}}; do
		if [ -d "priv/localisation/$lang" ]; then
			echo "Pruning blocked locale: $lang"
			rm -rf "priv/localisation/$lang"
		fi
	done
	for dir in priv/localisation/*/; do
		lang=$(basename "$dir")
		[ "$lang" = "en" ] && continue
		translated=$({ cat "$dir"LC_MESSAGES/*.po 2>/dev/null || true; } | awk '
			function flush(){ if(instr && !inhdr && content!="") c++; content=""; instr=0 }
			/^msgid "/ { flush(); inhdr=($0=="msgid \"\"") }
			/^msgstr/ { flush(); instr=1; s=$0; sub(/^msgstr(\[[0-9]+\])? /,"",s); gsub(/^"|"$/,"",s); content=s; next }
			/^"/ { if(instr){ s=$0; gsub(/^"|"$/,"",s); content=content s } next }
			/^[[:space:]]*$/ { flush() }
			END { flush(); print c+0 }
		')
		if [ "${translated:-0}" -eq 0 ]; then
			echo "Pruning empty locale: $lang"
			rm -rf "$dir"
		fi
	done

	# after the pruning, so the shares only cover the locales that stay. Not in CI: the escript needs bonfire_common's mix tasks, and the pull job has no Elixir or deps.
	if [ -z "${CI:-}" ]; then
		just escript_common localise_coverage
	else
		echo "Skipping localise_coverage in CI"
	fi

@localise-tx-push:
	tx push

# Pushes to Transifex the source strings of each resource in .tx/config whose source file is here, and skips the others: a domain kept by an extension the current flavour doesn't have is never gathered by `localise-sync`. Writes to the shared Transifex project
localise-tx-push-sources:
	#!/usr/bin/env bash
	set -euo pipefail
	resources=""
	while read -r header source; do
		id=$(echo "$header" | sed -E 's/^\[o:([^:]+):p:([^:]+):r:([^]]+)\]$/\2.\3/')
		if [ -f "$source" ]; then resources="$resources $id"; else echo "Skipping $id: $source is not in this flavour"; fi
	done < <(awk '/^\[o:/ {header=$1} /^source_file/ {print header, $3}' .tx/config)
	[ -n "$resources" ] || { echo "No resource in .tx/config has its source here" >&2; exit 1; }
	tx push $resources

# Fails when no `.pot` in priv/localisation has a `#. URLs:` comment, ie. the ui tests ran without the annotator (BONFIRE_POT_URL_BASE set) or it annotated nothing. Run it after the ui suite
localise-check-annotated:
	#!/usr/bin/env bash
	set -euo pipefail
	annotated=$({ grep -l '^#\. URLs:' priv/localisation/*.pot 2>/dev/null || true; } | wc -l | tr -d ' ')
	echo "$annotated sources have page URLs"
	[ "$annotated" -gt 0 ] || { echo "No string was annotated with the pages it rendered on, see the POAnnotator notes in the ui test log" >&2; exit 1; }

# Push translations for a specific language to Transifex, to be used only if editing the .po files locally or using a different tool (pass --replace-edited-strings to override reviewed strings)
@localise-tx-push-lang-files lang *args='':
	tx push -t -l {{lang}} -f {{args}}

# @localise-extract-push: localise-extract localise-tx-push

@assets-prepare:
	-mkdir -p priv/static
	-mkdir -p priv/static/data
	-mkdir -p priv/static/data/uploads
	-mkdir -p rel/overlays/
	-cp lib/*/*/overlay/* rel/overlays/
# -just mix bonfire.gen_tailwind_sources

# Workarounds for some issues running migrations
@db-pre-migrations:
	-touch deps/*/lib/migrations.ex
	-touch extensions/*/lib/migrations.ex
	-touch forks/*/lib/migrations.ex
	-touch priv/repo/*

# Generate secrets and append them to .env; copy the config templates to config/deploy/ if missing
secrets:
	#!/usr/bin/env bash
	set -euo pipefail
	env_file=$(readlink .env 2>/dev/null || echo .env)
	just rands >> "$env_file"
	just _deploy-config sonic.cfg
	just _deploy-config Caddyfile2
	just _deploy-config Caddyfile2-https
	just _deploy-config postgres.conf.tmpl
	echo "Secrets appended to .env"

# Copy a config template to config/deploy/ if missing. The copy is gitignored and never overwritten without asking: when the template changed since the last check (eg. the [channel.search] -> [search] move in Sonic 1.8), show the changes and ask whether to keep or replace the copy. `.FILE.base` holds the template version of the last check.
_deploy-config file:
	#!/usr/bin/env bash
	set -euo pipefail
	template="config/templates/{{file}}" copy="config/deploy/{{file}}" base="config/deploy/.{{file}}.base"
	if [ ! -f "$copy" ]; then
	  cp "$template" "$copy"
	  cp "$template" "$base"
	elif cmp -s "$template" "$copy"; then
	  cp "$template" "$base"
	elif [ ! -f "$base" ] || ! cmp -s "$template" "$base"; then
	  if [ -f "$base" ]; then
	    echo "$template changed since $copy was last checked:"
	    diff -u "$base" "$template" || true
	  else
	    echo "$copy differs from $template (- your copy, + template):"
	    diff -u "$copy" "$template" || true
	  fi
	  if { exec 3</dev/tty; } 2>/dev/null && read -r -u 3 -p "Keep your copy [k] or replace it with the template, saving yours as $copy.bak [r]? " answer; then
	    exec 3<&-
	    if [ "$answer" = r ]; then
	      cp "$copy" "$copy.bak"
	      cp "$template" "$copy"
	      echo "Replaced $copy, yours is in $copy.bak"
	    else
	      echo "Kept $copy"
	    fi
	    cp "$template" "$base"
	  else
	    echo "WARNING: kept $copy unchanged. Run this again in a terminal to choose."
	  fi
	fi
#{{ if MIX_ENV == "prod" { "just rands" } else if WITH_DOCKER=="total" { "just rands" } else { "just mix-secrets" } }}

@rands:
	echo "SECRET_KEY_BASE=$(just rand 128)"
	echo "SIGNING_SALT=$(just rand 128)"
	echo "ENCRYPTION_SALT=$(just rand 128)"
	echo "RELEASE_COOKIE=$(just rand 42)"
	echo "POSTGRES_PASSWORD=$(just rand 42)"
	echo "MEILI_MASTER_KEY=$(just rand 42)"
	echo "SONIC_PASSWORD=$(just rand 42)"

@mix-secrets: 
	just escript_common secrets --file .env
# ./lib/mix/tasks/secrets/secrets 128 3

@escript_common name *args='':
	-rm lib/mix/tasks
	{{ if path_exists("lib/mix/tasks")=="true" { "echo ." } else {"just ln-mix-tasks"} }}
	just escript lib/mix/tasks {{name}} {{args}}

@escript_ext name *args='':
	{{ if path_exists("extensions/"+name)=="true" { "just escript extensions/ $name $args" } else {"just escript_dep $name $args"} }}

@escript_dep name *args='':
	just dep-check {{name}}
	{{ if path_exists("forks/"+name)=="true" { "just escript forks/ $name $args" } else {"just escript deps/$name $name $args"} }}

# Rebuilds when the binary is missing or anything under the project's lib/ or its mix.exs is newer. The deps and build go under _build/escripts/, never into the escript's own folder, because bonfire_common compiles every .ex under its lib/ and would pick up the deps' sources (the binary itself lands next to its mix.exs, which is git-ignored).
@escript path name *args='':
	cd {{path}}/{{name}}/ && if [ ! -x {{name}} ] || [ -n "$(find lib mix.exs -newer {{name}})" ]; then export MIX_DEPS_PATH={{justfile_directory()}}/_build/escripts/{{name}}/deps MIX_BUILD_PATH={{justfile_directory()}}/_build/escripts/{{name}}/_build; mix deps.get && mix escript.build; fi
	{{path}}/{{name}}/{{name}} {{args}}

@dep-check name:
	{{ if path_exists("forks/"+name)=="true" { "echo ." } else {"just deps-get"} }}

@ln-mix-tasks:
	mkdir -p lib/mix && cd lib/mix/ && {{ if path_exists("extensions/bonfire_common/lib/mix_tasks")=="true" { "echo Link to bonfire_common to dev clone && ln -sf ../../extensions/bonfire_common/lib/mix_tasks tasks" } else {"echo Link to bonfire_common to mix deps && just deps-get && ln -sf ../../deps/bonfire_common/lib/mix_tasks tasks"} }}

@rand length='128':
	openssl rand -hex {{length}} || echo {{ uuid() }}-{{ uuid() }}-{{ uuid() }}-{{ uuid() }}
# note: doesn't work in github CI ^

# Start or stop nix postgres server
@nix-db pg_cmd:
  pg_ctl -D ${PGDATA} -l ${PGDATA}/all.log -o "--unix_socket_directories='${PGDATA}'" $pg_cmd

# Initialize postgres database. Only need to run the first time!
nix-db-init: (nix-db "start")
  createdb ${PGDATABASE}
  createuser -dlsw ${PGUSERNAME}

# Bring up the services the nix devShell provides, when WITH_NIX=flake
nix-services services="db search":
	@[ "${WITH_NIX:-}" = "flake" ] \
	  || { echo "WITH_NIX is not 'flake': assuming postgres and meilisearch run elsewhere"; exit 0; }; \
	  [ -n "${PGDATA:-}" ] && command -v pg_ctl >/dev/null 2>&1 \
	  || { echo "WITH_NIX=flake but not inside the devShell: run 'nix develop' (or 'direnv allow') first"; exit 0; }; \
	  for svc in {{services}}; do case "$svc" in db) just _nix-db-up ;; search) just _nix-search-up ;; *) echo "No devShell service for '$svc', skipping" ;; esac; done

_nix-db-up:
	@pg_ctl -D "$PGDATA" status >/dev/null 2>&1 || just nix-db start

# Start meilisearch in the background, unless something already answers on its port.
# NOTE: the log goes next to --db-path, not inside it: meilisearch refuses to start on a
# non-empty data dir that has no VERSION file of its own.
_nix-search-up:
	@command -v meilisearch >/dev/null 2>&1 || { echo "No meilisearch in PATH, skipping"; exit 0; }; \
	  [ "${SEARCH_ADAPTER:-meili}" = "meili" ] || { echo "SEARCH_ADAPTER=${SEARCH_ADAPTER:-} has no devShell service, skipping"; exit 0; }; \
	  url="${SEARCH_MEILI_INSTANCE:-http://localhost:7700}"; \
	  curl -fsS -o /dev/null "$url/health" 2>/dev/null && exit 0; \
	  mkdir -p data/search/dev; \
	  (nohup meilisearch --db-path data/search/dev --http-addr "${url#http://}" --master-key "$MEILI_MASTER_KEY" --env development >> data/search/meilisearch.log 2>&1 &); \
	  echo "Started meilisearch on $url (log: data/search/meilisearch.log)"

@nix-search-stop:
	-pkill -f "meilisearch --db-path data/search/dev"

# to test federation locally you can use `just dev-federate` or `just test-federation-live-DRAGONS`
# and run this in seperate terminal to start the above tunnel: `just tunnel`

tunnel port local_port='4000':
	just tunnel-bore {{port}} {{local_port}}
# tunnel: tunnel-serveo

# port will match the resulting subdomain, eg. port 1 will result in https://1.dev.bonfire.cafe
@tunnel-bore port local_port='4000':
	bore local {{local_port}} --to {{BORE_SERVER}} --port {{port}} --secret ${BORE_SECRET}

@tunnel-localhost-run:
	echo "NOTE: you'll need to copy the generated domain name that will be printed below into HOSTNAME in your .env"
	ssh -R 80:localhost:4000 localhost.run

@tunnel-serveo:
	echo "NOTE: you'll need to copy the generated domain name that will be printed below into HOSTNAME in your .env"
	ssh -R localbonfire:80:localhost:4000 serveo.net

# this requires `cargo install tunnelto` (the homebrew version of tunnelto doesn't work)
@tunnel-tunnelto:
	echo "Opening tunnel on ${TUNNEL_SUBDOMAIN}.tunnelto.dev"
	tunnelto --subdomain $TUNNEL_SUBDOMAIN --port ${SERVER_PORT}

@local-tunnel-hostname:
	echo {{env_var_or_default('TUNNEL_DOMAIN', env_var_or_default('HOSTNAME', "localhost"))}}
#	echo "${TUNNEL_SUBDOMAIN}.tunnelto.dev"
# 	just tunnel-pyjamas

@tunnel-pyjamas:
	command -v wg-quick &> /dev/null || exit "You need to install Wireguard to run the tunnel/proxy. E.g. with: brew install wireguard-tools"
	([ -f tunnel.conf ] || curl https://tunnel.pyjam.as/{{PUBLIC_PORT}} > tunnel.conf) && (wg-quick up ./tunnel.conf || cat tunnel.conf) | pcregrep -o1 'https:\/\/([^/]+)'

@tunnel-pyjamas-down:
	wg-quick down ./tunnel.conf

with-docker-total:
	just with-docker-switch WITHOUT_DOCKER_TOTAL WITH_DOCKER_TOTAL
	
without-docker-total:
	just with-docker-switch WITH_DOCKER_TOTAL WITHOUT_DOCKER_TOTAL
	
with-docker-switch old_dir new_dir:
	mkdir -p data/{{ old_dir }} 
	mkdir -p data/{{ new_dir }} 
	mv _build data/{{ old_dir }} 
	mv assets/node_modules data/{{ old_dir }} 
	mv data/{{ new_dir }}/_build ./ 
	mv data/{{ new_dir }}/node_modules assets/

cloudron-secrets-generate location:
	cloudron env set --app {{location}} SECRET_KEY_BASE="$(just rand)"
	cloudron env set --app {{location}} SIGNING_SALT="$(just rand)"
	cloudron env set --app {{location}} ENCRYPTION_SALT="$(just rand)"
