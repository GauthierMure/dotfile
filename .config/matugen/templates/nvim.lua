vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.g.colors_name = "matugen"

local c = {
  bg        = "{{colors.surface.default.hex}}",
  bg_alt    = "{{colors.surface_container.default.hex}}",
  bg_high   = "{{colors.surface_container_high.default.hex}}",
  fg        = "{{colors.on_surface.default.hex}}",
  fg_dim    = "{{colors.on_surface_variant.default.hex}}",
  outline   = "{{colors.outline.default.hex}}",
  border    = "{{colors.outline_variant.default.hex}}",
  primary   = "{{colors.primary.default.hex}}",
  on_prim   = "{{colors.on_primary.default.hex}}",
  prim_bg   = "{{colors.primary_container.default.hex}}",
  prim_fg   = "{{colors.on_primary_container.default.hex}}",
  secondary = "{{colors.secondary.default.hex}}",
  tertiary  = "{{colors.tertiary.default.hex}}",
  error     = "{{colors.error.default.hex}}",
}

local set = vim.api.nvim_set_hl

-- Interface
set(0, "Normal",         { fg = c.fg, bg = c.bg })
set(0, "NormalFloat",    { fg = c.fg, bg = c.bg_alt })
set(0, "FloatBorder",    { fg = c.primary, bg = c.bg_alt })
set(0, "CursorLine",     { bg = c.bg_alt })
set(0, "CursorLineNr",   { fg = c.primary, bold = true })
set(0, "LineNr",         { fg = c.outline })
set(0, "SignColumn",     { bg = c.bg })
set(0, "VertSplit",      { fg = c.border })
set(0, "WinSeparator",   { fg = c.border })
set(0, "Visual",         { fg = c.prim_fg, bg = c.prim_bg })
set(0, "Search",         { fg = c.on_prim, bg = c.primary })
set(0, "IncSearch",      { fg = c.on_prim, bg = c.tertiary, bold = true })
set(0, "StatusLine",     { fg = c.fg, bg = c.bg_high })
set(0, "StatusLineNC",   { fg = c.fg_dim, bg = c.bg_alt })
set(0, "Pmenu",          { fg = c.fg, bg = c.bg_alt })
set(0, "PmenuSel",       { fg = c.on_prim, bg = c.primary, bold = true })
set(0, "MatchParen",     { fg = c.tertiary, bg = c.bg_high, bold = true })

-- Syntaxe
set(0, "Comment",        { fg = c.outline, italic = true })
set(0, "Constant",       { fg = c.tertiary })
set(0, "String",         { fg = c.secondary })
set(0, "Identifier",     { fg = c.fg })
set(0, "Function",       { fg = c.primary })
set(0, "Statement",      { fg = c.tertiary, bold = true })
set(0, "Keyword",        { fg = c.tertiary })
set(0, "Operator",       { fg = c.fg_dim })
set(0, "PreProc",        { fg = c.primary })
set(0, "Type",           { fg = c.secondary, bold = true })
set(0, "Special",        { fg = c.primary })
set(0, "Error",          { fg = c.error, bold = true })
set(0, "Todo",           { fg = c.on_prim, bg = c.tertiary, bold = true })

-- Diagnostics et Treesitter
set(0, "DiagnosticError", { fg = c.error })
set(0, "DiagnosticWarn",  { fg = c.tertiary })
set(0, "DiagnosticInfo",  { fg = c.primary })
set(0, "DiagnosticHint",  { fg = c.secondary })
set(0, "@comment",        { link = "Comment" })
set(0, "@string",         { link = "String" })
set(0, "@function",       { link = "Function" })
set(0, "@keyword",        { link = "Keyword" })
set(0, "@type",           { link = "Type" })
set(0, "@variable",       { fg = c.fg })
