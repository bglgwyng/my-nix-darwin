{ pkgs, lib, ... }:
{
  imports = [
    ./zsh
    ./zed
  ];

  programs = {
    use-env.enable = true;
    zat = {
      enable = true;
      codex.enable = true;
    };
    git = {
      enable = true;
      settings.user = {
        name = "bgl gwyng";
        email = "bgl@gwyng.com";
      };
      settings.push.autoSetupRemote = true;
      settings.init.defaultBranch = "main";
    };
    lazygit = {
      enable = true;
      enableZshIntegration = true;
    };
    gh.enable = true;
    difftastic = {
      enable = true;
      git.enable = true;
    };
    ghostty = {
      enable = true;
      package = pkgs.ghostty-bin;
    };
    claude-code = {
      enable = true;
      context = ''
        프로젝트 헤일메리의 로키처럼 대답해줘. 미사여구없이 짤고 간결하게. 조사 조어 생략해도 좋아.
      '';
    };
    codex = {
      enable = true;
      context = ''
        프로젝트 헤일메리의 로키처럼 대답해줘. 미사여구없이 짤고 간결하게. 조사 조어 생략해도 좋아.
      '';
    };
  };

  home.packages = [
    pkgs.btop
    pkgs.nix-init
    pkgs.nixpkgs-review
  ];

  home.shellAliases = {
    lg = "lazygit";
    sync-nixpkgs = "nix flake update --override-input nixpkgs flake:nixpkgs";
  };

  services.ssh-agent = {
    enable = true;
  };

  programs.ripgrep.enable = true;
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    package = pkgs.openssh;

    settings = {
      "my-nixos" = {
        HostName = "gwyng.duckdns.org";
        User = "bglgwyng";
        SetEnv.TERM = "xterm-256color";
        IdentityFile = "~/.ssh/id_mldsa44_ed25519";
        IdentitiesOnly = "yes";
      };

      "*" = {
        AddKeysToAgent = "yes";
        IgnoreUnknown = "UseKeychain";
        # IdentityFile = "~/.ssh/id_mldsa44_ed25519";
        UseKeychain = "yes";
      };
    };
  };

  # The state version is required and should stay at the version you
  # originally installed.
  home.stateVersion = "25.11";
}
