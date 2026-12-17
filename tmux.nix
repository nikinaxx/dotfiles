{ pkgs, ... }: {
  programs.tmux = {
    enable = true;
    baseIndex = 1;               # also sets pane-base-index
    mouse = true;
    terminal = "tmux-256color";
    clock24 = true;              # tmux default; the module would otherwise force 12h
    secureSocket = false;        # keep the socket in /tmp like now, so running sessions stay visible

    plugins = [
      {
        plugin = pkgs.tmuxPlugins.catppuccin;   # v2.1.3
        extraConfig = ''
          set -g @catppuccin_flavor 'mocha'
          set -g @catppuccin_status_background "#1f1f1f"
          set -g @catppuccin_window_text " #W"
          set -g @catppuccin_window_current_text " #W"
          set -g @catppuccin_window_current_number_color "#{@thm_blue}"
          set -g @catppuccin_session_color "#{?client_prefix,#{E:@thm_red},#{E:@thm_blue}}"
          set -g window-status-current-style default
          set -g window-status-separator ""
        '';
      }
      {
        plugin = pkgs.tmuxPlugins.resurrect;
        extraConfig = ''
          set -g @resurrect-capture-pane-contents 'on'
        '';
      }
    ];

    extraConfig = ''
      set -g renumber-windows on

      # terminal title
      set -g set-titles on
      set -g set-titles-string "Terminal"

      # Alt+1/2/3 to switch windows
      bind -n M-1 select-window -t 1
      bind -n M-2 select-window -t 2
      bind -n M-3 select-window -t 3
      bind -n M-4 select-window -t 4
      bind -n M-5 select-window -t 5
      bind -n M-6 select-window -t 6
      bind -n M-7 select-window -t 7
      bind -n M-8 select-window -t 8
      bind -n M-9 select-window -t 9

      # true colour
      set -ga terminal-overrides ",*:Tc"

      # yazi image previews
      set -g allow-passthrough on
      set -ga update-environment TERM
      set -ga update-environment TERM_PROGRAM

      # two-line status bar: bar on top, blank spacer line under it
      # (unset first so reloads start from the default formats)
      set -gu status-format
      set -g status 2
      set -g 'status-format[1]' ""
      set -g status-position top

      set -g status-left "#{E:@catppuccin_status_session}"
      set -g status-left-length 50

      set -g status-right-length 100
      set -g status-right "#{P:#[fg=#{@thm_crust}]#[bg=#{?pane_active,#{@thm_blue},#{@thm_overlay_2}}] #{pane_index} #[fg=#{@thm_fg}]#[bg=#{?pane_active,#{@thm_surface_1},#{@thm_surface_0}}] #{pane_current_command} }#[fg=#{@thm_crust},bg=#{@thm_blue}]  #[fg=#{@thm_blue},bg=default]"

      # session persistence: continuum must load after status-right is set,
      # because it hooks its autosave into status-right
      set -g @continuum-restore 'on'
      set -g @continuum-save-interval '15'
      run-shell ${pkgs.tmuxPlugins.continuum}/share/tmux-plugins/continuum/continuum.tmux
    '';
  };
}
