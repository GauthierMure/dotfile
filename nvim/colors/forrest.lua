vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.g.colors_name = "forrest"

local c = {
  bg        = "#131828",
  bg_dark   = "#14192a",
  surface   = "#1e2438",
  border    = "#4a5578",
  fg        = "#eef2fa",
  fg_muted  = "#8e9cc2",
  cyan      = "#4eb8cc",
  cyan_hi   = "#22d3ee",
  peach     = "#f7a899",
  rose      = "#e87a82",
  mint      = "#5eead4",
  amber     = "#f4c08a",
  lavender  = "#d896b8",
  blue      = "#9bb0e0",
  none      = "NONE",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Interface générale (bg = c.none pour laisser passer la transparence de Ghostty)
hi("Normal",       { fg = c.fg, bg = c.none })
hi("NormalNC",     { fg = c.fg, bg = c.none })
hi("NormalFloat",  { fg = c.fg, bg = c.bg_dark })
hi("FloatBorder",  { fg = c.cyan, bg = c.bg_dark })
hi("WinSeparator", { fg = c.border, bg = c.none })

-- Curseur, lignes et sélection
hi("Cursor",       { fg = c.bg, bg = c.cyan_hi })
hi("CursorLine",   { bg = c.surface })
hi("CursorLineNr", { fg = c.peach, bold = true })
hi("LineNr",       { fg = c.border })
hi("SignColumn",   { bg = c.none })
hi("Visual",       { bg = "#263352" })
hi("Search",       { fg = c.bg, bg = c.peach })
hi("IncSearch",    { fg = c.bg, bg = c.cyan_hi })

-- Menus et barre de statut
hi("StatusLine",   { fg = c.fg, bg = c.bg_dark })
hi("StatusLineNC", { fg = c.fg_muted, bg = c.bg_dark })
hi("Pmenu",        { fg = c.fg_muted, bg = c.bg_dark })
hi("PmenuSel",     { fg = c.bg, bg = c.cyan, bold = true })
hi("PmenuThumb",   { bg = c.border })
hi("TabLine",      { fg = c.fg_muted, bg = c.bg_dark })
hi("TabLineSel",   { fg = c.bg, bg = c.cyan, bold = true })
hi("TabLineFill",  { bg = c.bg_dark })

-- Syntaxe standard
hi("Comment",      { fg = c.fg_muted, italic = true })
hi("Constant",     { fg = c.amber })
hi("String",       { fg = c.mint })
hi("Character",    { fg = c.mint })
hi("Number",       { fg = c.amber })
hi("Boolean",      { fg = c.peach, bold = true })
hi("Identifier",   { fg = c.fg })
hi("Function",     { fg = c.cyan_hi })
hi("Statement",    { fg = c.lavender })
hi("Keyword",      { fg = c.lavender, italic = true })
hi("Operator",     { fg = c.cyan })
hi("PreProc",      { fg = c.peach })
hi("Type",         { fg = c.blue })
hi("Special",      { fg = c.peach })
hi("Delimiter",    { fg = c.fg_muted })
hi("Error",        { fg = c.rose, bold = true })
hi("Todo",         { fg = c.bg, bg = c.amber, bold = true })

-- Treesitter
hi("@variable",           { fg = c.fg })
hi("@variable.builtin",   { fg = c.rose })
hi("@variable.parameter", { fg = c.peach })
hi("@function",           { fg = c.cyan_hi })
hi("@function.builtin",   { fg = c.cyan })
hi("@keyword",            { fg = c.lavender, italic = true })
hi("@string",             { fg = c.mint })
hi("@number",             { fg = c.amber })
hi("@type",               { fg = c.blue })
hi("@property",           { fg = c.cyan })
hi("@punctuation.bracket",{ fg = c.fg_muted })
hi("@comment",            { fg = c.fg_muted, italic = true })

-- Diagnostics LSP
hi("DiagnosticError",          { fg = c.rose })
hi("DiagnosticWarn",           { fg = c.amber })
hi("DiagnosticInfo",           { fg = c.cyan })
hi("DiagnosticHint",           { fg = c.mint })
hi("DiagnosticUnderlineError", { undercurl = true, sp = c.rose })
hi("DiagnosticUnderlineWarn",  { undercurl = true, sp = c.amber })
hi("DiagnosticUnderlineInfo",  { undercurl = true, sp = c.cyan })
hi("DiagnosticUnderlineHint",  { undercurl = true, sp = c.mint })
