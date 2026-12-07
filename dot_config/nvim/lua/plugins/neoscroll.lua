---@type LazySpec
return {
  "karb94/neoscroll.nvim",
  specs = {
    {
      "AstroNvim/astrocore",
      ---@param opts AstroCoreOpts
      opts = function(_, opts)
        local maps = opts.mappings or {}
        maps.n = maps.n or {}
        maps.x = maps.x or {}
        maps.n["zz"] = { function() require("neoscroll").zz { half_win_duration = 250 } end, desc = "Center screen" }
        maps.x["zz"] = maps.n["zz"]
        maps.n["zt"] = { function() require("neoscroll").zt { half_win_duration = 250 } end, desc = "Top screen" }
        maps.x["zt"] = maps.n["zt"]
        maps.n["zb"] = { function() require("neoscroll").zb { half_win_duration = 250 } end, desc = "Bottom screen" }
        maps.x["zb"] = maps.n["zb"]
        opts.mappings = maps
      end,
    },
  },
  opts = {
    mappings = { "<C-b>", "<C-f>", "<C-y>", "<C-e>" },
  },
}
