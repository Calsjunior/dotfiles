-- stylua: ignore start
local config = {
  general = {
    gaps_in          = 4,
    gaps_out         = 6,
    border_size      = 1,
    resize_on_border = false,
    allow_tearing    = false,
    layout           = "scrolling",
  },

  decoration = {
    rounding       = 14,
    rounding_power = 4,
  },

  dwindle = {
    preserve_split = true,
  },

  scrolling = {
    fullscreen_on_one_column = true,
    column_width             = 0.667,
    focus_fit_method         = 1,
    follow_focus             = true,
    wrap_focus               = true,
    wrap_swapcol             = true,
    explicit_column_widths   = "0.333, 0.5, 0.667, 1.0",
  },

  master = {
    new_status = "master",
  },

  misc = {
    disable_hyprland_logo      = true,
    force_default_wallpaper    = 0,
    initial_workspace_tracking = 0,
    vrr                        = 3,
  },

  binds = {
    workspace_back_and_forth = true,
    allow_workspace_cycles   = true,
    pass_mouse_when_bound    = false,
  },

  xwayland = {
    enabled            = true,
    force_zero_scaling = true,
  },

  input = {
    kb_layout  = "us,kh",
    kb_variant = "",
    kb_model   = "",
    kb_options = "caps:escape",
    kb_rules   = "",

    repeat_rate  = 35,
    repeat_delay = 200,

    follow_mouse = 1,
    sensitivity  = 0.2,
    accel_profile = "flat",

    touchpad = {
      clickfinger_behavior    = false,
      disable_while_typing    = true,
      drag_lock               = false,
      middle_button_emulation = true,
      natural_scroll          = true,
      scroll_factor           = 0.2,
      tap_to_click            = true,
    },
  },

  animations = {
    enabled = true,
  },
}

local devices = {
  {
    name        = "ftcs0038:00-2808:0106-touchpad",
    sensitivity = 1,
  },
}

local gestures = {
  {
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
  },
}

hl.config(config)

for _, dev in ipairs(devices) do hl.device(dev) end
for _, gest in ipairs(gestures) do hl.gesture(gest) end
-- stylua: ignore end
