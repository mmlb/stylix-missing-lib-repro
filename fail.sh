#!/usr/bin/env bash
set -x
nix build -v --no-link --show-trace .#nixosConfigurations.fail.config.system.build.toplevel
