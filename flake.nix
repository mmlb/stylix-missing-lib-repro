{
  description = "Minimal reproducer for https://github.com/nix-community/stylix/issues/47";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable-small/nixexprs.tar.xz";
    stylix.url = "github:danth/stylix";
    stylix.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    { nixpkgs, stylix, ... }:
    let
      mods = [
        stylix.nixosModules.stylix
        (
          { pkgs, ... }:
          {
            boot.loader.grub.device = "nodev";
            fileSystems."/".device = "nodev";
            stylix.enable = true;
            stylix.autoEnable = false;
            stylix.base16Scheme = "${pkgs.base16-schemes}/share/themes/espresso.yaml";
            stylix.image = null;
            system.stateVersion = "23.11";
          }
        )
      ];
    in
    {
      nixosConfigurations.pass = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = mods;
      };
      nixosConfigurations.fail = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = mods ++ [ ({ documentation.nixos.includeAllModules = true; }) ];
      };
    };
}
