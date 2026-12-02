{ config, lib, ... }:

{
  config = lib.mkIf config.myModules.tmux.enable {
    programs.tmux.extraConfig = ''
      # Split pane menggunakan | dan - di direktori aktif saat ini
      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      unbind '"'
      unbind %

      # Buka window baru di direktori aktif saat ini
      bind c new-window -c "#{pane_current_path}"

      # Reload file konfigurasi dengan Prefix + r
      bind r source-file ~/.config/tmux/tmux.conf \; display-message "Tmux config reloaded!"
    '';
  };
}
