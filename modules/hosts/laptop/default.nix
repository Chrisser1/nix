{ self, inputs, ... }: {
  flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = {
      inherit inputs;
    };
    modules = [
      self.nixosModules.laptop-configuration
      self.nixosModules.desktop-host
      {home-manager.sharedModules = [self.homeModules.laptop-home];}
    ];
  };
}
