{ config, pkgs, lib, inputs, username, ... }: { # <--- 1. Added 'lib' here

  imports = [ 
    inputs.mac-app-util.homeManagerModules.default
    inputs.nixvim.homeModules.nixvim
    inputs.sops-nix.homeManagerModules.sops
    
    # Program Modules
    ./programs/kitty.nix
    ./programs/zsh.nix
    ./programs/nixvim.nix
  ];

  home.username = username;
  home.homeDirectory = "/Users/${username}";
  home.stateVersion = "25.05";

  # --- UNIVERSAL PACKAGES ---
  home.packages = [ pkgs.defaultbrowser ];

  # --- SESSION VARIABLES ---
  home.sessionVariables = {
    XDG_CONFIG_HOME = "${config.home.homeDirectory}/.config";
  };

  # --- KARABINER ---
  xdg.configFile."karabiner/karabiner.json".text = builtins.toJSON {
    global = {
      check_for_updates_on_startup = true;
      show_in_menu_bar = true;
      show_profile_name_in_menu_bar = false;
    };
    profiles = [
      {
        name = "Hyprland Logic";
        selected = true;
        complex_modifications = {
          rules = [
            {
              description = "Physical Ctrl=Cmd | Physical Cmd=Ctrl(Hold)/Spotlight(Tap)";
              manipulators = [
                {
                  type = "basic";
                  from = { key_code = "left_control"; modifiers = { optional = ["any"]; }; };
                  to = [ { key_code = "left_command"; } ];
                }
                {
                  type = "basic";
                  from = { key_code = "left_command"; modifiers = { optional = ["any"]; }; };
                  to = [ { key_code = "left_control"; } ];
                  to_if_alone = [ { key_code = "spacebar"; modifiers = ["left_command"]; } ];
                }
              ];
            }
          ];
        };
        devices = []; 
        fn_function_keys = [];
        virtual_hid_keyboard = { keyboard_type_v2 = "ansi"; };
      }
    ];
  };

  # <--- 2. CHANGED FROM pkgs.lib.hm TO lib.hm BELOW
  home.activation.setDefaultBrowser = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      ${pkgs.defaultbrowser}/bin/defaultbrowser chromium
  '';
  
  programs.home-manager.enable = true;
}
