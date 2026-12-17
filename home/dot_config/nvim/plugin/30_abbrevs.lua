-- =============================================================================
-- 󰞘 Abbreviations
-- -----------------------------------------------------------------------------

local iabbrev = vim.cmd.iabbrev

-- Expand only when the abbreviation is the entire `:` command so far
local function cabbrev(lhs, rhs)
  vim.keymap.set("ca", lhs, function()
    local is_command = vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == lhs
    return is_command and rhs or lhs
  end, { expr = true })
end

-- Insert mode -----------------------------------------------------------------
iabbrev("Gridpoint", "GridPoint")

-- Command-line mode -----------------------------------------------------------
cabbrev("W", "w")
cabbrev("Wa", "wa")
cabbrev("Q", "q")
cabbrev("Qa", "qa")
cabbrev("Xa", "xa")
