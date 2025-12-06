{ pkgs, ... }: {
  services.yabai = {
    enable = true;
    enableScriptingAddition = true; 
    config = {
      layout = "bsp";
      auto_balance = "off";
      top_padding = 10;
      bottom_padding = 10;
      left_padding = 10;
      right_padding = 10;
      window_gap = 10;
      mouse_modifier = "ctrl";
      mouse_action1 = "move";
      mouse_action2 = "resize";
    };
  };

  # DISABLE the Nix service to stop the permission conflict
  services.skhd.enable = false; 

  # Manually generate the config file at /etc/skhdrc
  environment.etc."skhdrc".text = ''
      # App Shortcuts
      ctrl + shift - b : open -a "Chromium"
      ctrl + shift - c : open -a "ChatGPT"
      ctrl + shift - g : open -a "Google Chrome"
      ctrl + shift - m : open -a "Messages"
      ctrl + shift - e : open -a "Mail"
      ctrl + shift - , : open -a "Signal"
      ctrl + shift - n : open -a "Standard Notes"
      ctrl + shift - f : open ~
      
      # Windows Alignment 
      ctrl + shift - s : skhd -k "cmd + shift - 4" 
      ctrl + alt - l : skhd -k "cmd + ctrl - q"
      ctrl + shift - escape : open -a "Activity Monitor"

      # Terminal 
      ctrl - return : open "/Applications/Nix Apps/kitty.app" 

      # Focus 
      ctrl - h : yabai -m window --focus west
      ctrl - j : yabai -m window --focus south
      ctrl - k : yabai -m window --focus north
      ctrl - l : yabai -m window --focus east

      # Move Window
      ctrl + shift - h : yabai -m window --warp west
      ctrl + shift - j : yabai -m window --warp south
      ctrl + shift - k : yabai -m window --warp north
      ctrl + shift - l : yabai -m window --warp east
      ctrl - q : yabai -m window --close

      # Workspaces
      ctrl - 1 : yabai -m space --focus 1
      ctrl - 2 : yabai -m space --focus 2
      ctrl - 3 : yabai -m space --focus 3
      ctrl - 4 : yabai -m space --focus 4
      
      # Utilities
      ctrl + shift - space : yabai -m window --toggle float --grid 4:4:1:1:2:2
      ctrl - f : yabai -m window --toggle zoom-fullscreen
      # Note: We use the Homebrew restart command here now
      ctrl + shift - r : yabai --restart-service && skhd --restart-service

      # Stacking
      ctrl - s : yabai -m space --layout stack
      ctrl - b : yabai -m space --layout bsp

      # Change monitor focus
      ctrl + alt - h : yabai -m display --focus west
      ctrl + alt - l : yabai -m display --focus east

      # Send window to monitor
      ctrl + alt + shift - h : yabai -m window --display west
      ctrl + alt + shift - l : yabai -m window --display east
  '';
}
