set shell := ["bash", "-eu", "-o", "pipefail", "-c"]

default:
    @just --list

fmt:
    nix fmt

verify: lint
    nix flake check --no-write-lock-file

[group("lint")]
fmt-check:
    nix fmt -- --ci

[group("lint")]
statix:
    statix check . -i hardware-configuration.nix

[group("lint")]
deadnix:
    deadnix .

[group("lint")]
lint: fmt-check statix deadnix

[group("build")]
build-os hostname="desktop": lint verify
    nh os build . -H "{{ hostname }}"

[group("build")]
build-home username="ember": lint verify
    nh home build . -c "{{ username }}"

[group("build")]
build username="ember" hostname="desktop":
    just build-os {{ hostname }} && just build-home {{ username }}
