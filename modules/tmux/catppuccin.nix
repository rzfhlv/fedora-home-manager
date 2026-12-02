{ config, lib, ... }:

{
  config = lib.mkIf config.myModules.tmux.enable {
    programs.tmux.extraConfig = ''
      # Path instalasi plugin TPM (harus di direktori yang writable)
      set-environment -g TMUX_PLUGIN_MANAGER_PATH '~/.tmux/plugins/'

      # Daftar Plugin TPM
      set -g @plugin 'tmux-plugins/tpm'
      set -g @plugin 'tmux-plugins/tmux-sensible'
      set -g @plugin 'tmux-plugins/tmux-yank'
      set -g @plugin 'christoomey/vim-tmux-navigator'
      set -g @plugin 'catppuccin/tmux'

      # Pengaturan Tema Catppuccin
      set -g @catppuccin_flavour 'frappe'
      set -g status on
      set -g status-position top
      set -g status-right-length 100
      set -g status-left-length 100
      set -g status-left ""
      set -g @catppuccin_window_status_style 'rounded'
      set -g status-right "#{E:@catppuccin_status_application}#{E:@catppuccin_status_session}"
    '';
  };
}
