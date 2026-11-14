 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#12140d',
    base01 = '#1e2019',
    base02 = '#292b23',
    base03 = '#8e9381',
    base04 = '#c4c9b5',
    base05 = '#e3e3d7',
    base06 = '#e3e3d7',
    base07 = '#e3e3d7',
    base08 = '#ffb4ab',
    base09 = '#7fd9a4',
    base0A = '#bdcd9b',
    base0B = '#afd36b',
    base0C = '#7fd9a4',
    base0D = '#afd36b',
    base0E = '#bdcd9b',
    base0F = '#d9e9b5',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e3e3d7',          bg = '#12140d' })
  hi('TelescopeBorder',         { fg = '#8e9381',             bg = '#12140d' })
  hi('TelescopePromptNormal',   { fg = '#e3e3d7',          bg = '#12140d' })
  hi('TelescopePromptBorder',   { fg = '#8e9381',             bg = '#12140d' })
  hi('TelescopePromptPrefix',   { fg = '#afd36b',             bg = '#12140d' })
  hi('TelescopePromptCounter',  { fg = '#c4c9b5',  bg = '#12140d' })
  hi('TelescopePromptTitle',    { fg = '#12140d',             bg = '#afd36b' })
  hi('TelescopePreviewTitle',   { fg = '#12140d',             bg = '#bdcd9b' })
  hi('TelescopeResultsTitle',   { fg = '#12140d',             bg = '#7fd9a4' })
  hi('TelescopeSelection',      { fg = '#e3e3d7',          bg = '#292b23' })
  hi('TelescopeSelectionCaret', { fg = '#afd36b',             bg = '#292b23' })
  hi('TelescopeMatching',       { fg = '#afd36b',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e3e3d7',          bg = '#12140d' })
  hi('MiniPickBorder',         { fg = '#8e9381',             bg = '#12140d' })
  hi('MiniPickPrompt',   { fg = '#e3e3d7',          bg = '#12140d' })
  hi('MiniPickPromptPrefix',   { fg = '#afd36b',             bg = '#12140d' })
  hi('MiniPickBorderText',    { fg = '#12140d',             bg = '#afd36b' })
  hi('MiniPickMatchCurrent',      { fg = '#e3e3d7',          bg = '#292b23' })
  hi('MiniPickPromptCaret', { fg = '#afd36b',             bg = '#292b23' })
  hi('MiniPickMatchRanges',       { fg = '#afd36b',             bold = true })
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
