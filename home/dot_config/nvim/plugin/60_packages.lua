-- =============================================================================
--  Packages
-- -----------------------------------------------------------------------------

local add = vim.pack.add
local now = Config.now

-- Editor theme ----------------------------------------------------------------
-- Load before Snacks, which reads the Catppuccin palette during setup
now(function()
  add({ { src = "https://github.com/catppuccin/nvim", name = "catppuccin" } })

  local data_home = vim.env.XDG_DATA_HOME or vim.fs.normalize("~/.local/share")
  vim.opt.runtimepath:prepend(data_home .. "/barista/nvim")
  local ok, theme = pcall(require, "barista.theme")
  if ok then theme.setup() end
end)

-- Plugins ---------------------------------------------------------------------
require("pack.completion")
require("pack.editing")
require("pack.formatting")
require("pack.linting")
require("pack.lsp")
require("pack.mini")
require("pack.prose")
require("pack.snacks")
require("pack.tools")
require("pack.treesitter")
require("pack.ui")
require("pack.vcs")
require("pack.workflow")

-- Statusline ------------------------------------------------------------------
now(function()
  add({ "https://github.com/rebelot/heirline.nvim" })

  local load_statusline = function()
    package.loaded["ngs.statusline"] = nil
    require("ngs.statusline").setup()
  end

  vim.g.barista_reload = {
    notify = true,
    icon = "󰅶 ",
    callback = load_statusline,
  }

  load_statusline()
end)
