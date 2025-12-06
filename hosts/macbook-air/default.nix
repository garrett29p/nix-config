{ pkgs, username, ... }: {

  imports = [
    ./window-manager.nix
  ];

  # --- SYSTEM PACKAGES ---
  environment.systemPackages = with pkgs; [ 
    anki-bin
    iterm2
    kitty
    # librewolf (Removed: Installing via Homebrew instead)
    llm 
    neomutt 
    neovim
    protonmail-bridge
    sops
    youtube-music
  ];

  fonts.packages = with pkgs; [ nerd-fonts.inconsolata nerd-fonts.meslo-lg ];
  
  nix.settings.experimental-features = "nix-command flakes";
  nixpkgs.config.allowUnfree = true;

  users.users.${username} = {
    name = username;
    home = "/Users/${username}";
  };

  # Required for Homebrew & Dock management
  system.primaryUser = username;

  # --- MACOS DEFAULTS ---
  system.defaults = {
    dock.autohide = true;
    finder.FXPreferredViewStyle = "clmv";
    NSGlobalDomain.AppleInterfaceStyle = "Dark";
    NSGlobalDomain.NSAutomaticCapitalizationEnabled = false;
  };

  # --- HOMEBREW ---
  homebrew = {
    enable = true;
    caskArgs = { no_quarantine = true; };
    onActivation.cleanup = "zap";
    onActivation.autoUpdate = true;
    onActivation.upgrade = true;
    
    taps = [
      "koekeishiya/formulae"
    ];

    brews = [
      "koekeishiya/formulae/skhd"  # <--- ADDED: Using Homebrew binary for stable permissions
    ];

    casks = [
      "adobe-acrobat-reader" 
      "balenaetcher"
      "bluebubbles"
      "chatgpt"
      "deepl" 
      "displaylink" 
      "domzilla-caffeine" 
      "element" 
      "google-chrome"
      "imazing"
      "jan"
      "karabiner-elements"
      "libreoffice" 
      "librewolf" # <--- ENSURE THIS IS HERE (fixes the compile loop)
      "logi-options+"
      "macfuse" 
      "monitorcontrol"
      "proton-drive" 
      "proton-pass" 
      "proton-mail-bridge" 
      "protonvpn"
      "scroll-reverser"
      "signal"
      "standard-notes"
      "ungoogled-chromium"
      "veracrypt"
      "via"
    ];
    masApps = { "kindle" = 302584613; };
  };

  system.stateVersion = 6;
  nixpkgs.hostPlatform = "aarch64-darwin";
}
