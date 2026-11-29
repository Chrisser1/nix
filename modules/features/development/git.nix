{ self, ... }: {

  flake.homeModules.git = { pkgs, ... }: {
    programs.git = {
      enable = true;
      lfs.enable = true;
      settings = {
        user = {
          name = "Chrisser1";
          email = "chrisgthomsen0310@gmail.com";
        };
      };
    };

    # GitHub HTTPS auth via `gh auth login` (token stays in the keyring, not the Nix store).
    # Run `gh auth login` once per machine after rebuilding.
    programs.gh = {
      enable = true;
      gitCredentialHelper.enable = true;
    };
  };
}
