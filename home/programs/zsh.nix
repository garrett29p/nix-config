{ pkgs, ... }: {
  programs.zsh = { 
    enable = true;
    autosuggestion.enable = true;
    dotDir = ".config/zsh";
    enableCompletion = true;
    shellAliases = {
      hmsf = "home-manager switch --flake .";
      ".." = "cd ..";
    };
  };
}
