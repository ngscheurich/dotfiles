local add = vim.pack.add
local later, on_event, on_filetype =
  Config.later, Config.on_event, Config.on_filetype

-- ┎──────────────────────────────────────────────────┬────────────────────────┐
-- ┃  hotreload.nvim                                 │  tools                │
-- ┠──────────────────────────────────────────────────┴────────────────────────┤
-- ┃  Reload buffers when files change on disk                                │
-- ┖───────────────────────────────────────────────────────────────────────────┘
later(function()
  add({ "https://github.com/diogo464/hotreload.nvim" })
  require("hotreload").setup()
end)

-- ┎──────────────────────────────────────────────────┬────────────────────────┐
-- ┃  Minty                                          │  tools                │
-- ┠──────────────────────────────────────────────────┴────────────────────────┤
-- ┃  Preview and manipulate colors                                           │
-- ┖───────────────────────────────────────────────────────────────────────────┘
later(function() add({ "https://github.com/nvzone/minty" }) end)

-- ┎──────────────────────────────────────────────────┬────────────────────────┐
-- ┃  vim-dadbod-ui                                  │  tools, ui            │
-- ┠──────────────────────────────────────────────────┴────────────────────────┤
-- ┃  Query relational databases with dadbod.vim                              │
-- ┖───────────────────────────────────────────────────────────────────────────┘
local load_dadbod = function()
  -- Read while the plugin loads, so it must be set first
  vim.g.db_ui_use_nerd_fonts = 1

  add({
    "https://github.com/kristijanhusak/vim-dadbod-ui",
    "https://github.com/kristijanhusak/vim-dadbod-completion",
    "https://github.com/tpope/vim-dadbod",
  })
end

on_filetype("sql,mysql,plsql", load_dadbod)
on_event("CmdUndefined~DB,DBUI*", load_dadbod)

-- ┎──────────────────────────────────────────────────┬────────────────────────┐
-- ┃  Volt                                           │  tools                │
-- ┠──────────────────────────────────────────────────┴────────────────────────┤
-- ┃  Fast and reactive UI framework                                          │
-- ┖───────────────────────────────────────────────────────────────────────────┘
later(function() add({ "https://github.com/nvzone/volt" }) end)
