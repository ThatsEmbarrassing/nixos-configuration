set shell := ["bash", "-eu", "-o", "pipefail", "-c"]

default_hostname := env("NIXOS_CONFIG_HOST", `hostname`)
default_username := env("NIXOS_CONFIG_USER", `id -un`)

default:
    @just --list

fmt:
    nix fmt

[parallel]
verify username=default_username hostname=default_hostname: lint (check-os hostname) (check-home username hostname)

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

[group("check")]
check-os hostname=default_hostname:
    nix eval --raw --no-write-lock-file \
        {{ quote(".#nixosConfigurations." + hostname + ".config.system.build.toplevel.drvPath") }} > /dev/null

[group("check")]
check-home username=default_username hostname=default_hostname:
    nix eval --raw --no-write-lock-file \
        {{ quote(".#homeConfigurations." + username + "@" + hostname + ".activationPackage.drvPath") }} > /dev/null

[group("check")]
check-flake:
    nix flake check --no-build --no-write-lock-file

[group("build")]
build-os hostname=default_hostname: lint (check-os hostname)
    nh os build . -H {{ quote(hostname) }}

[group("build")]
build-home username=default_username hostname=default_hostname: lint (check-home username hostname)
    nh home build . -c {{ quote(username + "@" + hostname) }}

[group("build")]
build username=default_username hostname=default_hostname: (build-os hostname) (build-home username hostname)
