-- stylua: ignore start
local apps            = require("modules.programs")
local monitors        = require("modules.monitors")
local primary_monitor = os.getenv("PRIMARY_MONITOR") or monitors.internal.output

local function win_rule(name, match, opts)
  local rule = { name = name, match = match }
  for k, v in pairs(opts or {}) do rule[k] = v end
  hl.window_rule(rule)
end

local function ws_rule(workspace, opts)
  local rule = { workspace = workspace }
  for k, v in pairs(opts or {}) do rule[k] = v end
  hl.workspace_rule(rule)
end

-- Window rules ===============================================================
win_rule("smart-gaps-border", { workspace = "w[tv1]", float = false }, {
  border_size = 0,
  rounding    = 0,
})

win_rule("zen-browser-special", { class = "^(zen.*)$" }, {
  workspace = "special:web silent",
})

win_rule("termfilechooser-dialog", { class = "^(termfilechooser)$" }, {
  float  = true,
  size   = "900 600",
  center = true,
})

win_rule("screen-share-picker", { class = "^(xdg-desktop-portal-.*|hyprland-share-picker)$" }, {
  float = true,
  size  = "900 600",
})

-- Workspace rules ============================================================
-- Remove gaps when only 1 tiled window is visible
ws_rule("w[tv1]", { gaps_out = 0, gaps_in = 0 })

for i = 1, 5 do
  ws_rule(tostring(i), {
    monitor    = primary_monitor,
    persistent = true,
  })
end

-- Event hooks ================================================================
local web_spawning = false
hl.on("workspace.created", function(ws)
  if ws.name == "special:web" and ws.is_empty and not web_spawning then
    web_spawning = true
    hl.dispatch(hl.dsp.exec_cmd(apps.browser))
  end
end)

hl.on("window.open", function(w)
  web_spawning = false
  if w and w.floating then hl.dispatch(hl.dsp.window.center()) end
end)
-- stylua: ignore end
