 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#151515',
    base01 = '#222222',
    base02 = '#2c2c2c',
    base03 = '#636363',
    base04 = '#b0b0b0',
    base05 = '#e8e3e3',
    base06 = '#e8e3e3',
    base07 = '#e8e3e3',
    base08 = '#b66467',
    base09 = '#a988b0',
    base0A = '#8aa6a2',
    base0B = '#8da3b9',
    base0C = '#da96e9',
    base0D = '#96bfe9',
    base0E = '#96e9dd',
    base0F = '#bef4ec',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e8e3e3',          bg = '#151515' })
  hi('TelescopeBorder',         { fg = '#636363',             bg = '#151515' })
  hi('TelescopePromptNormal',   { fg = '#e8e3e3',          bg = '#151515' })
  hi('TelescopePromptBorder',   { fg = '#636363',             bg = '#151515' })
  hi('TelescopePromptPrefix',   { fg = '#8da3b9',             bg = '#151515' })
  hi('TelescopePromptCounter',  { fg = '#b0b0b0',  bg = '#151515' })
  hi('TelescopePromptTitle',    { fg = '#151515',             bg = '#8da3b9' })
  hi('TelescopePreviewTitle',   { fg = '#151515',             bg = '#8aa6a2' })
  hi('TelescopeResultsTitle',   { fg = '#151515',             bg = '#a988b0' })
  hi('TelescopeSelection',      { fg = '#e8e3e3',          bg = '#2c2c2c' })
  hi('TelescopeSelectionCaret', { fg = '#8da3b9',             bg = '#2c2c2c' })
  hi('TelescopeMatching',       { fg = '#8da3b9',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e8e3e3',          bg = '#151515' })
  hi('MiniPickBorder',         { fg = '#636363',             bg = '#151515' })
  hi('MiniPickPrompt',   { fg = '#e8e3e3',          bg = '#151515' })
  hi('MiniPickPromptPrefix',   { fg = '#8da3b9',             bg = '#151515' })
  hi('MiniPickBorderText',    { fg = '#151515',             bg = '#8da3b9' })
  hi('MiniPickMatchCurrent',      { fg = '#e8e3e3',          bg = '#2c2c2c' })
  hi('MiniPickPromptCaret', { fg = '#8da3b9',             bg = '#2c2c2c' })
  hi('MiniPickMatchRanges',       { fg = '#8da3b9',             bold = true })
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
