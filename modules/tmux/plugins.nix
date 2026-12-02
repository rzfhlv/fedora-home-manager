{ ... }:

{
  programs.tmux.extraConfig = ''
    # Direktori writable untuk TPM
    set-environment -g TMUX_PLUGIN_MANAGER_PATH '~/.tmux/plugins/'

    # Daftar Plugin TPM
    set -g @plugin 'tmux-plugins/tpm'
    set -g @plugin 'tmux-plugins/tmux-sensible'
    set -g @plugin 'tmux-plugins/tmux-yank'
    set -g @plugin 'christoomey/vim-tmux-navigator'
    set -g @plugin 'catppuccin/tmux'

    # Konfigurasi Plugin
    set -g @catppuccin_flavour 'mocha'
    set -g @catppuccin_window_status_style 'rounded'
  '';
}
