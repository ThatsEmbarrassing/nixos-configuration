set shell := ["bash", "-eu", "-o", "pipefail", "-c"]

default_hostname := env("NIXOS_CONFIG_HOST", `hostname`)
default_username := env("NIXOS_CONFIG_USER", `id -un`)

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
build-os hostname=default_hostname: lint verify
    nh os build . -H {{ quote(hostname) }}

[group("build")]
build-home username=default_username: lint verify
    nh home build . -c {{ quote(username) }}

[group("build")]
build username=default_username hostname=default_hostname:
    just build-os {{ quote(hostname) }} && just build-home {{ quote(username) }}
