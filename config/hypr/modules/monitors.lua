-- stylua: ignore start
local function make_monitor(spec)
  return {
    output   = spec.output,
    mode     = spec.mode,
    position = spec.position or "0x0",
    scale    = spec.scale    or "1",
  }
end

local monitors = {
  internal  = make_monitor({ output = "eDP-1", mode = "1920x1080@60" }),
  external1 = make_monitor({ output = "DP-3",  mode = "1920x1080@165" }),
  external2 = make_monitor({ output = "DP-1",  mode = "1920x1080@165" }),
}

local order = { monitors.internal, monitors.external1, monitors.external2 }

for _, m in ipairs(order) do hl.monitor(m) end

return monitors
-- stylua: ignore end
