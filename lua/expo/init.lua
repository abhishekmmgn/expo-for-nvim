-- Expo theme for Neovim.
-- Ported from https://github.com/expo/vscode-expo-theme (MIT) using the
-- colors from its built expo-dark.json / expo-light.json.
local M = {}

function M.setup(p, name)
  vim.o.background = p.background
  vim.o.termguicolors = true
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.g.colors_name = name

  local function hl(group, spec)
    vim.api.nvim_set_hl(0, group, spec)
  end

  -- Editor UI
  hl("Normal", { fg = p.fg, bg = p.bg })
  hl("NormalNC", { fg = p.fg, bg = p.bg })
  hl("NormalFloat", { fg = p.fg, bg = p.bg_float })
  hl("FloatBorder", { fg = p.border2, bg = p.bg_float })
  hl("SignColumn", { bg = p.bg })
  hl("EndOfBuffer", { fg = p.bg })
  hl("LineNr", { fg = p.muted })
  hl("CursorLine", { bg = p.bg_alt })
  hl("CursorLineNr", { fg = p.fg, bold = true })
  hl("Visual", { bg = p.sel })
  hl("Search", { fg = p.fg, bg = p.search })
  hl("IncSearch", { fg = p.bg, bg = p.accent })
  hl("MatchParen", { bg = p.sel, bold = true })
  hl("Pmenu", { fg = p.fg, bg = p.bg_side })
  hl("PmenuSel", { fg = p.fg, bg = p.sel })
  hl("WinSeparator", { fg = p.border2 })
  hl("StatusLine", { fg = p.fg2, bg = p.bg_side })
  hl("StatusLineNC", { fg = p.muted, bg = p.bg_side })
  hl("TabLine", { fg = p.fg2, bg = p.bg_side })
  hl("TabLineSel", { fg = p.fg, bg = p.bg_alt })
  hl("TabLineFill", { bg = p.bg_side })
  hl("Folded", { fg = p.comment, bg = p.bg_alt })
  hl("NonText", { fg = p.border2 })
  hl("Whitespace", { fg = p.border2 })
  hl("Directory", { fg = p.blue })
  hl("Title", { fg = p.blue, bold = true })
  hl("ErrorMsg", { fg = p.red })
  hl("WarningMsg", { fg = p.yellow })
  hl("ModeMsg", { fg = p.fg2 })

  -- Legacy syntax groups (used when Treesitter is off for a filetype)
  hl("Comment", { fg = p.comment })
  hl("Constant", { fg = p.blue })
  hl("String", { fg = p.string })
  hl("Character", { fg = p.string })
  hl("Number", { fg = p.yellow })
  hl("Float", { fg = p.yellow })
  hl("Boolean", { fg = p.pink })
  hl("Identifier", { fg = p.fg })
  hl("Function", { fg = p.blue })
  hl("Statement", { fg = p.pink })
  hl("Conditional", { fg = p.pink })
  hl("Repeat", { fg = p.pink })
  hl("Label", { fg = p.pink })
  hl("Keyword", { fg = p.pink })
  hl("Exception", { fg = p.pink })
  hl("PreProc", { fg = p.pink })
  hl("Include", { fg = p.pink })
  hl("Define", { fg = p.pink })
  hl("StorageClass", { fg = p.pink })
  hl("Operator", { fg = p.comment })
  hl("Type", { fg = p.green })
  hl("Structure", { fg = p.green })
  hl("Special", { fg = p.orange })
  hl("Tag", { fg = p.orange })
  hl("Delimiter", { fg = p.muted })
  hl("Underlined", { fg = p.blue, underline = true })
  hl("Todo", { fg = p.yellow, bold = true })
  hl("Error", { fg = p.red })

  -- Treesitter captures, mapped from the VS Code token colors
  local treesitter = {
    ["@comment"] = { fg = p.comment },

    ["@keyword"] = { fg = p.pink },
    ["@keyword.function"] = { fg = p.pink },
    ["@keyword.return"] = { fg = p.pink },
    ["@keyword.import"] = { fg = p.pink },
    ["@keyword.export"] = { fg = p.pink },
    ["@keyword.operator"] = { fg = p.comment },
    ["@keyword.modifier"] = { fg = p.red },

    ["@string"] = { fg = p.string },
    ["@string.escape"] = { fg = p.orange },
    ["@string.regex"] = { fg = p.orange },
    ["@number"] = { fg = p.yellow },
    ["@number.float"] = { fg = p.yellow },
    ["@boolean"] = { fg = p.pink },

    ["@constant"] = { fg = p.blue },
    ["@constant.builtin"] = { fg = p.pink },
    ["@variable"] = { fg = p.fg },
    ["@variable.builtin"] = { fg = p.pink },
    ["@variable.member"] = { fg = p.fg },
    ["@property"] = { fg = p.fg },

    ["@function"] = { fg = p.blue },
    ["@function.builtin"] = { fg = p.pink },
    ["@function.call"] = { fg = p.purple },
    ["@function.method"] = { fg = p.blue },
    ["@function.method.call"] = { fg = p.purple },
    ["@constructor"] = { fg = p.blue },

    ["@type"] = { fg = p.green },
    ["@type.builtin"] = { fg = p.pink },
    ["@type.definition"] = { fg = p.green },
    ["@module"] = { fg = p.fg },
    ["@namespace"] = { fg = p.fg },

    -- JSX / HTML tags: tag name orange, attribute name red, brackets muted
    ["@tag"] = { fg = p.orange },
    ["@tag.builtin"] = { fg = p.orange },
    ["@tag.attribute"] = { fg = p.red },
    ["@tag.delimiter"] = { fg = p.muted },
    ["@attribute"] = { fg = p.red },

    ["@operator"] = { fg = p.comment },
    ["@punctuation"] = { fg = p.muted },
    ["@punctuation.bracket"] = { fg = p.muted },
    ["@punctuation.delimiter"] = { fg = p.muted },
    ["@punctuation.special"] = { fg = p.muted },

    ["@markup.heading"] = { fg = p.blue, bold = true },
    ["@markup.strong"] = { fg = p.pink, bold = true },
    ["@markup.italic"] = { fg = p.green, italic = true },
    ["@markup.strikethrough"] = { fg = p.red, strikethrough = true },
    ["@markup.link"] = { fg = p.blue },
    ["@markup.link.url"] = { fg = p.blue, underline = true },
    ["@markup.raw"] = { fg = p.yellow },
    ["@markup.list"] = { fg = p.comment },
  }

  -- LSP semantic tokens (TypeScript language server)
  local semantic = {
    ["@lsp.type.class"] = { fg = p.blue },
    ["@lsp.type.interface"] = { fg = p.green },
    ["@lsp.type.enum"] = { fg = p.green },
    ["@lsp.type.type"] = { fg = p.green },
    ["@lsp.type.typeParameter"] = { fg = p.green },
    ["@lsp.type.function"] = { fg = p.blue },
    ["@lsp.type.method"] = { fg = p.blue },
    ["@lsp.type.property"] = { fg = p.fg },
    ["@lsp.type.variable"] = { fg = p.fg },
    ["@lsp.type.parameter"] = { fg = p.fg },
    ["@lsp.type.namespace"] = { fg = p.fg },
    ["@lsp.type.decorator"] = { fg = p.red },
  }

  for group, spec in pairs(treesitter) do
    hl(group, spec)
  end
  for group, spec in pairs(semantic) do
    hl(group, spec)
  end

  -- Diagnostics
  hl("DiagnosticError", { fg = p.red })
  hl("DiagnosticWarn", { fg = p.yellow })
  hl("DiagnosticInfo", { fg = p.blue })
  hl("DiagnosticHint", { fg = p.fg2 })
  hl("DiagnosticUnderlineError", { sp = p.red, undercurl = true })
  hl("DiagnosticUnderlineWarn", { sp = p.yellow, undercurl = true })
  hl("DiagnosticUnderlineInfo", { sp = p.blue, undercurl = true })
  hl("DiagnosticUnderlineHint", { sp = p.fg2, undercurl = true })

  -- Diff
  hl("DiffAdd", { fg = p.green })
  hl("DiffDelete", { fg = p.red })
  hl("DiffChange", { fg = p.yellow })
  hl("DiffText", { fg = p.blue, bold = true })
end

return M
