 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#0e150b',
    base01 = '#1a2217',
    base02 = '#242c20',
    base03 = '#87957f',
    base04 = '#bccbb3',
    base05 = '#dce5d4',
    base06 = '#dce5d4',
    base07 = '#dce5d4',
    base08 = '#ffb4ab',
    base09 = '#44e3d7',
    base0A = '#8fd979',
    base0B = '#5ee944',
    base0C = '#39dcd0',
    base0D = '#57e23d',
    base0E = '#8fd979',
    base0F = '#aaf692',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#dce5d4',          bg = '#0e150b' })
  hi('TelescopeBorder',         { fg = '#87957f',             bg = '#0e150b' })
  hi('TelescopePromptNormal',   { fg = '#dce5d4',          bg = '#0e150b' })
  hi('TelescopePromptBorder',   { fg = '#87957f',             bg = '#0e150b' })
  hi('TelescopePromptPrefix',   { fg = '#5ee944',             bg = '#0e150b' })
  hi('TelescopePromptCounter',  { fg = '#bccbb3',  bg = '#0e150b' })
  hi('TelescopePromptTitle',    { fg = '#0e150b',             bg = '#5ee944' })
  hi('TelescopePreviewTitle',   { fg = '#0e150b',             bg = '#8fd979' })
  hi('TelescopeResultsTitle',   { fg = '#0e150b',             bg = '#44e3d7' })
  hi('TelescopeSelection',      { fg = '#dce5d4',          bg = '#242c20' })
  hi('TelescopeSelectionCaret', { fg = '#5ee944',             bg = '#242c20' })
  hi('TelescopeMatching',       { fg = '#5ee944',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#dce5d4',          bg = '#0e150b' })
  hi('MiniPickBorder',         { fg = '#87957f',             bg = '#0e150b' })
  hi('MiniPickPrompt',   { fg = '#dce5d4',          bg = '#0e150b' })
  hi('MiniPickPromptPrefix',   { fg = '#5ee944',             bg = '#0e150b' })
  hi('MiniPickBorderText',    { fg = '#0e150b',             bg = '#5ee944' })
  hi('MiniPickMatchCurrent',      { fg = '#dce5d4',          bg = '#242c20' })
  hi('MiniPickPromptCaret', { fg = '#5ee944',             bg = '#242c20' })
  hi('MiniPickMatchRanges',       { fg = '#5ee944',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
