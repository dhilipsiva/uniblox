set positional-arguments
set shell := ["bash", "-euo", "pipefail", "-c"]

default:
    @just --justfile workflow.just --list

# Run a recipe from the project's Justfile in its development shell.
task recipe *args:
    @case "$1" in browser-e2e) shell=browser ;; *) shell=default ;; esac; \
      exec nix develop ".#$shell" --command just --justfile Justfile -- "$@"

check: (task "check")

lint: (task "lint")

test: (task "test")

test-all: (task "test-all")

ci: (task "ci")

wasm: (task "wasm")

browser-e2e: wasm (task "browser-e2e")
