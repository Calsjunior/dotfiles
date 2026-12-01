require("modules.monitors")
require("modules.autostart")
require("modules.settings")
require("modules.animations")
require("modules.rules")
require("modules.keymaps")

-- For Noctalia Color templates
require("noctalia").apply_theme()

-- Local overrides (gitignored) ===============================================
pcall(require, "local")
