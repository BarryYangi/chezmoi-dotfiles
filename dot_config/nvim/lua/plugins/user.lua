---@type LazySpec
return {
  { "max397574/better-escape.nvim", enabled = false },
  {
    "L3MON4D3/LuaSnip",
    config = function(plugin, opts)
      require "astronvim.plugins.configs.luasnip"(plugin, opts)
      require("luasnip").filetype_extend("javascript", { "javascriptreact" })
    end,
  },
}
