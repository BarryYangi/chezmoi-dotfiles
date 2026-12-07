local prefix = "<Leader>gB"

---@type LazySpec
return {
  "f-person/git-blame.nvim",
  specs = {
    {
      "AstroNvim/astrocore",
      ---@type AstroCoreOpts
      opts = {
        mappings = {
          n = {
            [prefix] = { desc = "Git Blame Functions" },
            [prefix .. "c"] = { "<Cmd>GitBlameOpenCommitURL<CR>", desc = "Git Blame Open Commit URL" },
            [prefix .. "s"] = { "<Cmd>GitBlameCopySHA<CR>", desc = "Git Blame Copy SHA" },
            [prefix .. "o"] = { "<Cmd>GitBlameOpenFileURL<CR>", desc = "Git Blame Open File URL" },
            [prefix .. "y"] = { "<Cmd>GitBlameCopyFileURL<CR>", desc = "Git Blame Copy File URL" },
          },
        },
      },
    },
  },
  opts = {
    enabled = true,
    date_format = "%r",
    message_template = "  <author> 󰔠 <date> 󰈚 <summary>  <sha>",
    message_when_not_committed = "  Not Committed Yet",
  },
}
