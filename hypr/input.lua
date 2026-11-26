-- Keep only your personal input overrides here. Uncommented settings below
-- replace Omarchy's defaults.

-- Natural (inverse) touchpad scrolling.
-- Windows does not expose a numeric touchpad scroll-speed setting, so keep
-- Omarchy's standard touchpad scroll factor explicitly.
hl.config({
  input = {
    -- Mouse acceleration on (libinput adaptive profile). "flat" would turn it off.
    accel_profile = "adaptive",
    touchpad = {
      natural_scroll = true,
      scroll_factor = 0.4,
      clickfinger_behavior = false,
    },
  },
})

-- Mouse sensitivity / acceleration for USB gaming mouse only (default: 0, range -1 to 1).
hl.device({
  name = "usb-gaming-mouse-",
  sensitivity = -0.5,
  accel_profile = "adaptive",
})

-- Disable Caps Lock entirely (do nothing).
hl.config({
  input = {
    kb_options = "caps:none",
  },
})

-- Restore focus dispatcher's window-seeking behavior inside fullscreen windows
-- on a scrolling layout, so SUPER+LEFT/RIGHT can scroll away to adjacent tiles.
hl.config({
  binds = {
    movefocus_cycles_fullscreen = true,
  },
})
-- See https://wiki.hypr.land/Configuring/Basics/Variables/#input
-- hl.config({
--   input = {
--     -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt.
--     kb_layout = "us,dk,eu",
--     kb_options = "compose:caps,shift:both_capslock_cancel,grp:alts_toggle",
--
--     -- Use a specific keyboard variant if needed (e.g. intl for international keyboards).
--     kb_variant = "intl",
--
--     -- Change speed of keyboard repeat.
--     repeat_rate = 40,
--     repeat_delay = 250,
--
--     -- Start with numlock on by default.
--     numlock_by_default = true,
--
--     -- Increase sensitivity for mouse/trackpad (default: 0).
--     sensitivity = 0.35,
--
--     -- Turn off mouse acceleration (default: adaptive).
--     accel_profile = "flat",
--
--     touchpad = {
--       -- Use natural (inverse) scrolling.
--       natural_scroll = true,
--
--       -- Use two-finger clicks for right-click instead of lower-right corner.
--       clickfinger_behavior = true,
--
--       -- Control the speed of your scrolling.
--       scroll_factor = 0.4,
--
--       -- Enable the touchpad while typing.
--       disable_while_typing = false,
--
--       -- Left-click-and-drag with three fingers.
--       drag_3fg = 1,
--     },
--   },
-- })

-- App-specific touchpad scroll speeds.
-- o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
-- o.window("com.mitchellh.ghostty", { scroll_touchpad = 0.2 })

-- Four-finger vertical swipe to switch workspaces, including empty/new ones.
hl.config({
  gestures = {
    workspace_swipe_create_new = true,
  },
})
 hl.gesture({ fingers = 4, direction = "vertical", action = "workspace" })

-- Disable ELAN9008 touchscreen/stylus completely (kernel-unbound + compositor-ignored).
hl.device({
  name = "elan9008:00-04f3:40c3",
  enabled = false,
})
