---@type LazySpec
return {
  "folke/flash.nvim",
  opts = {
    label = {
      uppercase = false,
    },
  },
  keys = {
    { "<C-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
  },
}
