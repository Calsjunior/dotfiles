-- stylua: ignore start
local function create_spring(name, mass, stiffness, ratio)
  local dampening = ratio * 2 * math.sqrt(mass * stiffness)
  hl.curve(name, { type = "spring", mass = mass, stiffness = stiffness, dampening = dampening })
end

local function anim(leaf, opts)
  local spec = {
    leaf    = leaf,
    enabled = true,
    speed   = 10,
  }
  if opts then
    for k, v in pairs(opts) do spec[k] = v end
  end
  hl.animation(spec)
end

-- Springs ====================================================================
create_spring("niri_spring", 1, 800,  1.0)
create_spring("niri_snappy", 1, 1000, 1.0)

-- Global & Windows / Layers ==================================================
anim("global",     { bezier = "default" })
anim("windows",    { spring = "niri_snappy" })
anim("windowsIn",  { spring = "niri_snappy", style = "popin 80%" })
anim("windowsOut", { spring = "niri_snappy", style = "popin 80%" })
anim("layers",     { spring = "niri_snappy", style = "fade" })

-- Workspaces =================================================================
anim("workspaces",       { spring = "niri_spring", style = "slidevert" })
anim("specialWorkspace", { spring = "niri_snappy", style = "fade" })

-- Fades ======================================================================
anim("fadeIn",  { speed = 2, bezier = "default" })
anim("fadeOut", { speed = 2, bezier = "default" })
anim("fade",    { speed = 2, bezier = "default" })
-- stylua: ignore end
