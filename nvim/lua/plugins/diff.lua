local function toggle(command)
  return function()
    if require("diffview.lib").get_current_view() then
      vim.cmd("DiffviewClose")
    else
      vim.cmd(command)
    end
  end
end

return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose" },
  keys = {
    { "<leader>gd", toggle("DiffviewOpen"), desc = "Toggle Git changes" },
    { "<leader>gD", "<cmd>DiffviewOpen main...HEAD<CR>", desc = "Git changes since branching from main" },
    { "<leader>gf", toggle("DiffviewFileHistory %"), desc = "Toggle Git file history" },
    { "<leader>gl", toggle("DiffviewFileHistory"), desc = "Toggle Git repository history" },
    { "<leader>gq", "<cmd>DiffviewClose<CR>", desc = "Close Diffview" },
  },
}
