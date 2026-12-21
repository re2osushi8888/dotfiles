{ username, ... }: {
  nix.enable = false;

  nixpkgs.config.allowUnfree = true;

  environment.systemPath = [ "/opt/homebrew/bin" "/opt/homebrew/sbin" ];

  users.users.${username} = {
    name = username;
    home = "/Users/${username}";
  };

  homebrew = {
    enable = true;
    taps = [ "manaflow-ai/cmux" ];
    casks = [
      "claude"
      "cmux"
      "cursor"
      "discord"
      "font-jetbrains-mono"
      "ghostty"
      "google-chrome"
      "macskk"
      "obsidian"
      "slack"
      "visual-studio-code"
      "intellij-idea-ce"
      "raycast"
      "zed"
      "wezterm"
    ];
  };

  system.defaults = {
    NSGlobalDomain.AppleInterfaceStyle = "Dark";

    finder = {
      AppleShowAllExtensions = true;
      ShowPathbar = true;
    };

  };

  security.pam.services.sudo_local.touchIdAuth = true;

  system.keyboard = {
    enableKeyMapping = true;
    remapCapsLockToControl = true;
  };

  programs.zsh.enable = true;

  system.primaryUser = username;

  system.stateVersion = 5;
}
