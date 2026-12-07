-- AstroCommunity: upstream-maintained plugin packs and integrations.
-- Personal tweaks live in `lua/plugins/` as minimal overrides.

---@type LazySpec
return {
  "AstroNvim/astrocommunity",

  -- Colorscheme & appearance
  { import = "astrocommunity.colorscheme.catppuccin" },
  { import = "astrocommunity.color.transparent-nvim" },

  -- Language packs
  { import = "astrocommunity.pack.lua" },
  { import = "astrocommunity.pack.typescript" },
  { import = "astrocommunity.pack.tailwindcss" },
  { import = "astrocommunity.pack.html-css" },

  -- AI & completion
  { import = "astrocommunity.completion.copilot-lua" },
  { import = "astrocommunity.ai.copilotchat-nvim" },

  -- Editing, motion & UI
  { import = "astrocommunity.motion.flash-nvim" },
  { import = "astrocommunity.motion.nvim-surround" },
  { import = "astrocommunity.editing-support.rainbow-delimiters-nvim" },
  { import = "astrocommunity.git.git-blame-nvim" },
  { import = "astrocommunity.scrolling.neoscroll-nvim" },
  { import = "astrocommunity.utility.noice-nvim" },
  { import = "astrocommunity.lsp.lsp-signature-nvim" },

  -- Media & tracking
  { import = "astrocommunity.media.presence-nvim" },
  { import = "astrocommunity.media.vim-wakatime" },
}
