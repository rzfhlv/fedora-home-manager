{ config, pkgs, lib, ... }:

let
  cfg = config.myModules.tmux;
in
{
  imports = [
    ./keybinds.nix
    ./nord.nix
  ];

  options.myModules.tmux = {
    enable = lib.mkEnableOption "Aktifkan konfigurasi modular Tmux + TPM";

    prefix = lib.mkOption {
      type = lib.types.str;
      default = "C-b";
      description = "Prefix key untuk tmux";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.tmux = {
      enable = true;
      terminal = "tmux-256color";
      prefix = cfg.prefix;
      mouse = true;
      baseIndex = 1;
      escapeTime = 0;
      historyLimit = 50000;

      # Mengaktifkan dukungan True Color (RGB) untuk Neovim / tema modern
      extraConfig = lib.mkMerge [
        # (lib.mkBefore ''
        #   set -ag terminal-overrides ",xterm-256color:RGB"
        #   setw -g pane-base-index 1
        #   set -g renumber-windows on
        # '')

        (lib.mkBefore ''
          set -ga terminal-overrides ",xterm-256color:Tc"
          set -ga terminal-overrides ",*256col*:Tc"
          setw -g pane-base-index 1
          set -g renumber-windows on
        '')

        # Wajib di posisi paling akhir setelah plugins.nix & keybinds.nix
        (lib.mkAfter ''
          run '~/.tmux/plugins/tpm/tpm'
        '')
      ];
    };

    # Otomatis clone TPM jika folder belum tersedia
    home.activation.installTpm = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
        ${pkgs.git}/bin/git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
      fi
    '';
  };
}
