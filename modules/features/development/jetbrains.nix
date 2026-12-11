{ ... }: {
  flake.homeModules.jetbrains = { pkgs, ... }: {
    home.packages = with pkgs; [
      # jetbrains.datagrip
      intellij-idea
      # jetbrains.goland
    ];
  };
}
