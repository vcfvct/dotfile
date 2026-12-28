---@type LazySpec
return {
  "selimacerbas/mdkite.nvim",
  dependencies = { "selimacerbas/kitehost.nvim" },
  cmd = { "MdKite" },
  keys = {
    { "<leader>mt", "<cmd>MdKite toggle<cr>", desc = "Toggle Markdown preview" },
  },
}
