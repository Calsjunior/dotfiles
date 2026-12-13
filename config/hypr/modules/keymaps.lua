-- stylua: ignore start
local apps          = require("modules.programs")
local monitor_utils = require("scripts.monitor_utils")
local main_mod      = "SUPER"
local ipc           = apps.ipc

-- Bind helpers ===============================================================
local function resolve_rhs(action)
  if type(action) == "string" then return hl.dsp.exec_cmd(action) end
  return action
end

local function bind(spec, action, opts)
  hl.bind(main_mod .. " + " .. spec, resolve_rhs(action), opts)
end

local function bind_raw(spec, action, opts)
  hl.bind(spec, resolve_rhs(action), opts)
end

local function ipc_cmd(args)
  return ipc .. " " .. args
end

-- Applications ===============================================================
bind("Return", apps.terminal)
bind("C",      apps.editor)
bind("B",      hl.dsp.workspace.toggle_special("web"))
bind("E",      apps.file_manager)
bind("O",      apps.session)

-- Noctalia ===================================================================
-- Clipboard ------------------------------------------------------------------
bind("D",         ipc_cmd("panel-toggle launcher"))
bind("N",         ipc_cmd("panel-toggle control-center"))
bind("CTRL + B",  ipc_cmd("settings-toggle"))
bind("SHIFT + Q", ipc_cmd("panel-toggle session"))
bind("CTRL + N",  ipc_cmd("notification-clear-history"))
bind("V",         ipc_cmd("panel-toggle clipboard"))

-- Screenshots & OCR ----------------------------------------------------------
bind("SHIFT + PRINT", ipc_cmd("screenshot-region"))
bind("PRINT",         ipc_cmd("screenshot-fullscreen"))
bind("ALT + PRINT",   ipc_cmd("plugin fel/ocr:ocr all ocr-region"))

-- Record & Replay ------------------------------------------------------------
local sr = ipc .. " plugin noctalia/screen_recorder:service all "
bind("R",         sr .. "start focused")
bind("SHIFT + R", sr .. "start region")
bind("ALT + R",   sr .. "start portal")
bind("CTRL + R",  sr .. "stop")
bind("F9",        sr .. "replay-toggle")
bind("F10",       sr .. "replay-save")

-- Utility Scripts ============================================================
bind("SHIFT + C",     "hyprpicker -a")
bind("SHIFT + SPACE", "hyprctl switchxkblayout current next")
bind("F2",            monitor_utils.toggle_refresh_rate)

-- Window Focus, Move & Floating ==============================================
local directions = {
  h = "l",
  j = "d",
  k = "u",
  l = "r"
}

for key, dir in pairs(directions) do
  bind(key,               hl.dsp.focus({ direction = dir }))
  bind("SHIFT + " .. key, hl.dsp.window.swap({ direction = dir }))
end

bind("Q", hl.dsp.window.close())
bind("ALT + Q", function()
  local w = hl.get_active_window()
  if w ~= nil then os.execute("kill " .. w.pid) end
end)
bind("F", hl.dsp.window.fullscreen())
bind("SHIFT + F", function()
  hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
  hl.dispatch(hl.dsp.window.resize({ x = 1000, y = 600 }))
  hl.dispatch(hl.dsp.window.center())
end)

-- Workspaces & Special Workspace =============================================
for i = 1, 10 do
  local key = tostring(i % 10)
  bind(key, function()
    if hl.get_active_special_workspace() ~= nil then
      hl.dispatch(hl.dsp.workspace.toggle_special("magic"))
    end
    hl.dispatch(hl.dsp.focus({ workspace = i }))
  end)
  bind("SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

bind("S",          hl.dsp.workspace.toggle_special("magic"))
bind("SHIFT + S",  hl.dsp.window.move({ workspace = "special:magic" }))
bind("mouse_down", hl.dsp.focus({ workspace = "e+1" }))
bind("mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Scrolling Layout ===========================================================
bind("BracketRight",         hl.dsp.layout("move +col"))
bind("BracketLeft",          hl.dsp.layout("move -col"))
bind("SHIFT + BracketRight", hl.dsp.layout("swapcol r"))
bind("SHIFT + BracketLeft",  hl.dsp.layout("swapcol l"))
bind("EQUAL",                hl.dsp.layout("colresize +conf"))
bind("MINUS",                hl.dsp.layout("colresize -conf"))
bind("Comma",                hl.dsp.layout("consume_or_expel prev"))
bind("Period",               hl.dsp.layout("consume_or_expel next"))
bind("P",                    hl.dsp.layout("promote"))

-- Mouse ======================================================================
bind("mouse:272", hl.dsp.window.drag(),   { mouse = true })
bind("mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Media, Mic & Brightness ====================================================
local media_locked = { locked = true, repeating = true }
local media_once   = { locked = true }

for _, item in ipairs({
  { "XF86AudioRaiseVolume",  "volume-up",       media_locked },
  { "XF86AudioLowerVolume",  "volume-down",     media_locked },
  { "XF86AudioMute",         "volume-mute",     media_locked },
  { "XF86MonBrightnessUp",   "brightness-up",   media_once },
  { "XF86MonBrightnessDown", "brightness-down", media_once },
  { "XF86AudioNext",         "media next",      media_once },
  { "XF86AudioPause",        "media toggle",    media_once },
  { "XF86AudioPlay",         "media toggle",    media_once },
  { "XF86AudioPrev",         "media previous",  media_once },
}) do
  bind_raw(item[1], ipc_cmd(item[2]), item[3])
end

bind_raw("XF86AudioMicMute", "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle", media_locked)
bind("M",                    "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")
-- stylua: ignore end
