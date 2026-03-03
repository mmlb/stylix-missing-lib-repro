#!/usr/bin/env bash
set -x
nix build -v --no-link --show-trace .#nixosConfigurations.pass.config.system.build.toplevel
