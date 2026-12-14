# expo-for-nvim

A Neovim port of the [Expo VS Code theme](https://github.com/expo/vscode-expo-theme), in dark and light variants.

- `expo-dark`: the Expo dark theme
- `expo-light`: the Expo light theme

The colors come from the theme's built `expo-dark.json` and `expo-light.json`. VS Code's TextMate scopes are mapped to Neovim's Treesitter captures and LSP semantic tokens, so the colors are close to the VS Code theme, not an exact match.

## Install (lazy.nvim)

```lua
{
  "abhishekmmgn/expo-for-nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("expo-dark")
  end,
}
```

Then switch themes at any time with:

```vim
:colorscheme expo-dark
:colorscheme expo-light
```

## Notes

- For full colors in TSX, JSX, and other languages, install the matching Treesitter parsers (for example `tsx`, `typescript`, `html`, `css`).
- For TypeScript semantic colors, run a language server such as `ts_ls`.

## License

MIT. The original theme is copyright 650 Industries, Inc. (Expo) and is also MIT-licensed. See [LICENSE](LICENSE).
