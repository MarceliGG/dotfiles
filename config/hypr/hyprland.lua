require("keybinds")
require("animations")
require("autostart")
require("minimize")
require("layouts")

hl.config({
  general = {
    border_size = 1,
    gaps_in = 0,
    gaps_out = 0,

    col = {
      active_border = { colors = { "rgba(4499c2ff)", "rgba(049450ff)" }, angle = 45 },
      inactive_border = "rgba(222222ff)"
    },

    layout = "master"
  },

  decoration = {
    rounding = 0,

    blur = {
      enabled = false,
      size = 3,
      passes = 2,
      xray = true,
      noise = 0,
    },

    shadow = {
      enabled = false,
    },

    wobble = {
      enabled = true
    }
  },

  input = {
    kb_layout = "pl",
    kb_options = "caps:escape,altwin:swap_lalt_lwin",
    accel_profile = "flat",
    follow_mouse = 1,

    touchpad = {
      natural_scroll = true,
      disable_while_typing = false,
    }
  },

  gestures = {
    workspace_swipe_distance = 200,
    workspace_swipe_use_r = true,
  },

  binds = {
    movefocus_cycles_fullscreen = true,
    drag_threshold = 1,
    drag_center_window = false,
  },

  master = {
    mfact = 0.5
  },

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    key_press_enables_dpms = true,
    float_force_onscreen = 1,
    on_focus_under_fullscreen = 1,
  },

  ecosystem = {
    no_update_news = true,
    no_donation_nag = true,
  },

  scrolling = {
    explicit_column_widths = "0.3, 0.5, 0.7, 1"
  }
})

hl.monitor({
  output = "eDP-1",
  mode = "1920x1080@60",
  scale = 1
})

hl.monitor({
  output = "",
  mode = "highres",
})

hl.gesture({ fingers = 3, direction = "vertical", action = "workspace" })
hl.gesture({ fingers = 3, direction = "horizontal", scale = 2, action = "scroll_move" })
hl.gesture({ fingers = 3, direction = "pinch", action = "cursor_zoom", mode = "live" })

-- Smart border
hl.window_rule({
  match = {
    float = false,
    workspace = "w[tv1]"
  },
  border_size = 0
})
