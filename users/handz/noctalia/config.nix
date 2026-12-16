{ inputs, user-info, ... }:

{
  home-manager.users.${user-info.name}.programs.noctalia.settings = {
    audio = {
      enable_overdrive = true;
      spectrum_frame_rate = 30;
    };
    backdrop.enabled = true;
    bar.default = {
      capsule = true;
      capsule_fill = "surface_container_high";
      margin_ends = 0;
      radius_top_left = 0;
      radius_top_right = 0;
      capsule_group = [
        {
          enabled = true;
          id = "net";
          members = [ "network_rx" "network_tx" ];
        }
        {
          enabled = true;
          id = "vol";
          members = [ "input_volume" "output_volume" ];
        }
      ];
      start = [ "clock" "summary" "media" ];
      center = [ "taskbar" ];
      end = [
        "group:net"
        "tray"
        "status"
        "privacy"
        "caffeine"
        "group:vol"
        "notifications"
        "color_picker"
      ];
    };
    control_center = {
      hidden_tabs = [ "monitor" "power" "bluetooth" ];
      shortcuts = [
        {
          type = "caffeine";
        }
        {
          type = "notification";
        }
        {
          type = "wallpaper";
        }
      ];
      sidebar = "full";
      sidebar_section = "full";
      width = 810;
    };
    idle = {
      pre_action_fade_seconds = 5;
      behavior = {
        screen-off = {
          action = "screen_off";
          enabled = true;
          locked_timeout = 60.0;
          timeout = 600.0;
        };
        lock = {
          action = "lock";
          enabled = true;
          timeout = 660.0;
        };
      };
      behavior_order = [ "screen-off" "lock" ];
    };
    keybinds.copy = [ "Ctrl+c" "Ctrl+Shift+c" ];
    lockscreen.transition_duration = 100;
    lockscreen_widgets.enabled = false;
    notification.border_width = 2.0;
    osd = {
      border_width = 2.0;
      kinds.media = false;
      position = "top_right";
    };
    shell = {
      animation.speed = 2.0;
      clipboard_auto_paste = "off";
      clipboard_history_max_entries = 10000;
      # TODO: use value from fonts
      font_family = "JetBrainsMono NF";
      launch_apps_as_systemd_services = true;
      launcher = {
        auto_paste = "off";
        default_view = "pinned";
        show_session_button = false;
      };
      panel = {
        border_width = 2.0;
        clipboard_position = "bottom_center";
        launcher_position = "bottom_center";
        open_near_click_control_center = true;
        session_placement = "floating";
        session_position = "center";
      };
      screen_time_enabled = true;
      session.actions = [
        {
          action = "lock";
          countdown_seconds = 10.0;
          enabled = true;
          shortcut = "KP_1";
          variant = "default";
        }
        {
          action = "logout";
          countdown_seconds = 10.0;
          enabled = true;
          shortcut = "KP_2";
          variant = "default";
        }
        {
          action = "reboot";
          countdown_seconds = 10.0;
          enabled = true;
          shortcut = "KP_3";
          variant = "default";
        }
        {
          action = "shutdown";
          countdown_seconds = 10.0;
          enabled = true;
          shortcut = "KP_6";
          variant = "destructive";
        }
      ];
      settings_expand_all_groups = true;
      show_close_buttons = false;
      show_location = false;
    };
    theme = {
      builtin = "Eldritch";
      mode = "dark";
      templates.builtin_ids = [ "alacritty" "gtk3" "gtk4" "niri" "qt" ];
    };
    wallpaper = {
      transition = [ "honeycomb" ];
      transition_on_startup = true;
    };
    widget = {
      clock.format = "{:%H:%M %A, %d.%m.%Y}";
      input_volume.show_label = false;
      output_volume.show_label = false;
      media = {
        art_size = 22;
        max_length = 350;
        show_progress = true;
        title_scroll = "always";
      };
      network_rx.visualization = "none";
      network_tx.visualization = "none";
      status = {
        type = "fel/quill:status";
        enable_scroll = false;
      };
      summary = {
        ram_display_mode = "used";
        show_cpu_details_in_tooltip = true;
        show_download = false;
        show_gpu_temperature = "on";
        show_gpu_usage = "on";
        show_gpu_vram = "on";
        show_swap = false;
        show_upload = false;
        type = "tmelik/system-monitor:summary";
      };
      taskbar = {
        capsule = false;
        font_scale = 1.2;
        group_by_workspace = true;
        inactive_opacity = 0.4;
      };
    };
    plugin_settings = {
      "fel/quill" = {
        git_history = true;
        notes_dir = "~/Documents/Notes";
        panel_placement = "floating";
        panel_position = "center";
      };
      "noctalia/kaomoji".notify_on_copy = false;
    };
    plugins = {
      auto_update = "none";
      enabled = [
        "noctalia/kaomoji"
        "tmelik/system-monitor"
        "fel/quill"
        "whyoolw/sharednd"
        "dmopp/settings-to-nix"
      ];
      source = [
        {
          name = "official";
          kind = "path";
          location = "${inputs.noctalia-plugins}";
          enabled = true;
        }
        {
          name = "community";
          kind = "path";
          location = "${inputs.noctalia-plugins-community}";
          enabled = true;
        }
      ];
    };
  };
}
