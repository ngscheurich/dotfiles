local add = vim.pack.add
local on_filetype = Config.on_filetype

-- ┎──────────────────────────────────────────────────┬────────────────────────┐
-- ┃  vim-pencil                                     │  prose                │
-- ┠──────────────────────────────────────────────────┴────────────────────────┤
-- ┃   Tools that improve the prose writing experience                        │
-- ┖───────────────────────────────────────────────────────────────────────────┘
-- on_filetype("markdown,text", function()
--   add({ "https://github.com/preservim/vim-pencil" })
--   vim.fn["pencil#init"]()
-- end)

-- ┎──────────────────────────────────────────────────┬────────────────────────┐
-- ┃  render-markdown.nvim                           │  prose                │
-- ┠──────────────────────────────────────────────────┴────────────────────────┤
-- ┃   Improves Markdown document rendering                                   │
-- ┖───────────────────────────────────────────────────────────────────────────┘
on_filetype(
  "markdown",
  function()
    add({ "https://github.com/MeanderingProgrammer/render-markdown.nvim" })
  end
)

-- ┎──────────────────────────────────────────────────┬────────────────────────┐
-- ┃  peek.nvim                                      │  prose                │
-- ┠──────────────────────────────────────────────────┴────────────────────────┤
-- ┃   Live Markdown preview                                                  │
-- ┖───────────────────────────────────────────────────────────────────────────┘
local is_building = false

local build_peek = function(data)
  if is_building then return end

  local function fail(msg)
    vim.notify("peek.nvim build failed: " .. msg, vim.log.levels.ERROR)
  end

  if vim.fn.executable("deno") == 0 then
    fail("`deno` is not installed")
    return
  end

  is_building = true
  vim.system(
    { "deno", "task", "--quiet", "build:fast" },
    { cwd = data.path, env = { NO_COLOR = "1" }, text = true },
    vim.schedule_wrap(function(result)
      is_building = false
      -- The build script logs its errors but still exits with 0
      local has_error = ("\n" .. result.stderr):find("\n%w*Error: ")
      if result.code ~= 0 or has_error then fail(result.stderr) end
    end)
  )
end

-- Register at startup so the hook exists before `add()` installs the plugin
Config.on_packchanged(
  "peek.nvim",
  { "install", "update" },
  build_peek,
  "Build peek.nvim"
)

on_filetype("markdown", function()
  add({ "https://github.com/toppair/peek.nvim" })

  -- Plugins restored from the lockfile are installed by the first `add()` in
  -- `init.lua`, before the hook is registered
  local path = vim.pack.get({ "peek.nvim" }, { info = false })[1].path
  if not vim.uv.fs_stat(path .. "/public/main.bundle.js") then
    build_peek({ path = path })
  end

  require("peek").setup({
    theme = "light",
    app = "browser",
  })
  vim.api.nvim_create_user_command("PeekOpen", require("peek").open, {})
  vim.api.nvim_create_user_command("PeekClose", require("peek").close, {})
end)
