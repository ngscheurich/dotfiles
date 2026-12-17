_G.Snacks = {}
local nmap, nmap_leader = Config.nmap, Config.nmap_leader

local setup = function()
  local ok, palettes = pcall(require, "catppuccin.palettes")
  local zen_backdrop

  if ok then
    zen_backdrop = palettes.get_palette("mocha").base
  else
    local id = vim.fn.synIDtrans(vim.fn.hlID("Normal"))
    zen_backdrop = vim.fn.synIDattr(id, "bg")
  end

  require("snacks").setup({
    bigfile = { enabled = true },
    explorer = { enabled = true, replace_netrw = false },
    gitbrowse = { enabled = true },
    image = { enabled = true },
    indent = {
      enabled = true,
      indent = { enabled = false },
      scope = { enabled = true, only_current = true },
      animate = { enabled = false },
    },
    input = { enabled = true },
    notifier = { enabled = true },
    picker = { enabled = true },
    quickfile = { enabled = true },
    statuscolumn = { left = { "git", "sign" }, right = { "fold", "mark" } },
    zen = {
      enabled = true,
      toggles = { dim = true, line_number = false },
      show = { statusline = true },
      win = {
        width = 100,
        backdrop = { bg = zen_backdrop, blend = 0 },
      },
    },
  })
end

Config.now(function()
  vim.pack.add({ "https://github.com/folke/snacks.nvim" })

  setup()

  -- Keymaps -------------------------------------------------------------------

  local function pick(lhs, func, desc, layout)
    if layout == nil then layout = "default" end
    nmap(lhs, function() Snacks.picker[func]({ layout = layout }) end, desc)
  end

  -- Picker: Quick
  pick("<C-f>", "files", "Files", "bottom")
  pick("<C-.>", "lines", "Lines", "bottom")
  pick("<C-/>", "grep", "Grep", "bottom")
  pick("<C-Space>", "buffers", "Buffers", "select")

  -- Picker: General
  pick("<Leader><Leader>", "smart", "Smart files", "bottom")
  pick("<Leader>P", "resume", "Resume picker")

  -- Picker: Find
  pick("<Leader>pf", "git_files", "Git files", "bottom")
  pick("<Leader>pp", "projects", "Projects")
  pick("<Leader>pr", "recent", "Recent files", "bottom")

  -- Picker: Search
  pick("<Leader>pa", "autocmds", "Autocommands")
  pick("<Leader>pB", "grep_buffers", "Grep buffers")
  pick("<Leader>p:", "command_history", "Command history")
  pick("<Leader>pc", "commands", "Commands")
  pick("<Leader>pD", "diagnostics", "Diagnostics")
  pick("<Leader>pd", "diagnostics_buffer", "Diagnostics (buffer)", "bottom")
  pick("<Leader>ph", "help", "Help pages")
  pick("<Leader>pH", "highlights", "Highlights")
  pick("<Leader>pi", "icons", "Icons")
  pick("<Leader>pj", "jumps", "Jumps")
  pick("<Leader>pk", "keymaps", "Keymaps")
  pick("<Leader>pl", "loclist", "Location list", "bottom")
  pick("<Leader>pM", "man", "Man pages")
  pick("<Leader>pm", "marks", "Marks")
  pick("<Leader>pn", "notifications", "Notification history")
  pick("<Leader>pq", "qflist", "Quickfix list", "bottom")
  pick("<Leader>p\\", "registers", "Registers")
  pick("<Leader>p/", "search_history", "Search history")
  pick("<Leader>pu", "undo", "Undo history")
  pick("<Leader>pw", "grep_word", "Words", "bottom")

  -- Picker: Replacements
  pick("grr", "lsp_references", "References")
  pick("gO", "lsp_symbols", "Symbols")
  pick("gW", "lsp_workspace_symbols", "Symbols (workspace)")

  -- Other
  nmap_leader("e", function() Snacks.explorer.open() end, "Explore")

  nmap_leader("go", function() Snacks.gitbrowse() end, "Open on GitHub")

  nmap_leader("tz", function() Snacks.zen() end, "Zen mode")

  nmap_leader("ti", function()
    if Snacks.indent.enabled then
      Snacks.indent.disable()
    else
      Snacks.indent.enable()
    end
  end, "Indent guides")
end)

return { setup = setup }
