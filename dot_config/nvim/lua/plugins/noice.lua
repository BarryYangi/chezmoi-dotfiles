---@type LazySpec
return {
  "folke/noice.nvim",
  opts = {
    lsp = {
      message = {
        enabled = true,
        view = "mini",
      },
    },
    presets = {
      bottom_search = false,
      command_palette = false,
      long_message_to_split = true,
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
  },
}
