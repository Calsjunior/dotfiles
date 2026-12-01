-- stylua: ignore start
local terminal = "kitty -1"
local ipc      = "noctalia msg"

return {
  browser       = "zen-beta",
  desktop_shell = "noctalia",
  editor        = terminal .. " nvim",
  file_manager  = terminal .. " yazi",
  ipc           = ipc,
  scripts       = os.getenv("HOME") .. "/.config/hypr/scripts",
  session       = terminal .. [[ -e nvim -c "lua vim.schedule(function() require('mini.sessions').select() end)"]],
  terminal      = terminal,
}
-- stylua: ignore end
