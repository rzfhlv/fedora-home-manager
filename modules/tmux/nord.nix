{ config, lib, ... }:

{
  config = lib.mkIf config.myModules.tmux.enable {
    programs.tmux.extraConfig = ''
      set-environment -g TMUX_PLUGIN_MANAGER_PATH '~/.tmux/plugins/'

      # Daftar Plugin TPM
      set -g @plugin 'tmux-plugins/tpm'
      set -g @plugin 'tmux-plugins/tmux-sensible'
      set -g @plugin 'tmux-plugins/tmux-yank'
      set -g @plugin 'christoomey/vim-tmux-navigator'
      set -g @plugin 'arcticicestudio/nord-tmux'

      # Opsi opsional Nord (aktifkan powerline & warna latar default)
      set -g @nord_tmux_show_status_content "1"
      set -g @nord_tmux_no_patched_font "0"
    '';
  };
}
