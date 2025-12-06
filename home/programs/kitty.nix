{ pkgs, ... }: {
  programs.kitty = {
    enable = true;
    themeFile = "tokyo_night_night";
    
    settings = {
      font_family = "MesloLGS Nerd Font";
      font_size = "12.0";
      background_opacity = "0.975";
      hide_window_decorations = "titlebar-only";
      window_padding_width = "10";
      
      # MacOS Tweaks
      macos_option_as_alt = "yes";
      macos_quit_when_last_window_closed = "yes"; 
      
      # Clear defaults to prevent macOS keys (like Cmd+H) from intercepting
      clear_all_shortcuts = "yes";
    };

    keybindings = {
      # --- 1. AUTOCOMPLETE FIX ---
      # We map BOTH Cmd+E and Ctrl+E to send "Right Arrow" (\x1b[C).
      # This ensures it works whether Karabiner swaps the key or not.
      "cmd+e"  = "send_text all \\x1b[C";
      "ctrl+e" = "send_text all \\x1b[C";

      # --- 2. CLIPBOARD & BASICS ---
      "cmd+c"       = "copy_to_clipboard";
      "cmd+v"       = "paste_from_clipboard";
      "cmd+q"       = "quit";

      # --- 3. WINDOW MANAGEMENT ---
      "cmd+t"       = "new_tab";
      "cmd+w"       = "close_tab"; 
      "cmd+n"       = "new_os_window";
      "cmd+enter"   = "new_window";
      "cmd+shift+]" = "next_tab";
      "cmd+shift+[" = "previous_tab";

      # --- 4. FONT SIZE ---
      "cmd+equal"       = "change_font_size all +2.0";
      "cmd+minus"       = "change_font_size all -2.0";
      "cmd+0"           = "change_font_size all 0";
    };
  };
}
