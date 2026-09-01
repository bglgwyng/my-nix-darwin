{ pkgs, ... }:
{
  programs.zed-editor = {
    enable = true;
    extensions = [
      "nix"
      "haskell"
      "typst"
      #
      "catppuccin"
      "catppuccin-icons"
    ];
    userSettings = {
      git_panel = {
        tree_view = true;
      };
      edit_predictions = {
        disabled_globs = [
          ".env"
          ".env.*"
        ];
        mode = "eager";
      };
      tab_size = 2;
      agent_ui_font_size = 15.0;
      icon_theme = "Catppuccin Frappé";
      theme = "Catppuccin Frappé";
      ui_font_size = 15.0;
      buffer_font_size = 15.0;
      language_servers = [
        "..."
        "!nixd"
        "!eslint"
      ];
    };
  };
}
