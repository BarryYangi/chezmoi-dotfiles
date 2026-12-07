---@type LazySpec
return {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = {
    "MunifTanjim/nui.nvim",
  },
  specs = {
    {
      "AstroNvim/astrocore",
      optional = true,
      opts = {
        treesitter = {
          ensure_installed = { "regex", "vim" },
        },
      },
    },
    {
      "rebelot/heirline.nvim",
      optional = true,
      opts = function(_, opts)
        local noice_opts = require("astrocore").plugin_opts "noice.nvim"
        if vim.tbl_get(noice_opts, "lsp", "progress", "enabled") ~= false and opts.statusline and opts.statusline[9] then
          opts.statusline[9] = require("astroui.status").component.lsp { lsp_progress = false }
        end
      end,
    },
  },
  opts = function(_, opts)
    return require("astrocore").extend_tbl(opts, {
      lsp = {
        hover = {
          enabled = false,
          silent = true,
        },
        signature = {
          enabled = false,
        },
        message = {
          enabled = true,
          view = "mini",
          opts = {},
        },
      },
      presets = {
        bottom_search = false,
        command_palette = false,
        long_message_to_split = true,
        inc_rename = false,
        lsp_doc_border = true,
      },
      routes = {
        { filter = { event = "msg_show", find = "DB: Query%s" }, opts = { skip = true } },
        { filter = { event = "msg_show", find = "%swritten" }, opts = { skip = true } },
        { filter = { event = "msg_show", find = "%schange;%s" }, opts = { skip = true } },
        { filter = { event = "msg_show", find = "%s已写入" }, opts = { skip = true } },
        { filter = { event = "msg_show", find = ".*行发生改变.*" }, opts = { skip = true } },
        { filter = { event = "msg_show", find = ".*fewer lines" }, opts = { skip = true } },
        { filter = { event = "msg_show", find = "%-32603: Invalid offset" }, opts = { skip = true } },
      },
      notify = {
        -- Let snacks.notifier handle notifications
        enabled = false,
      },
    })
  end,
}
