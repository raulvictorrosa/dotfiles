-- Open Hunk in a floating terminal, like LazyVim does with LazyGit (<leader>gg).
-- Quit with `q`.
local function open_hunk()
  Snacks.terminal({ "hunk", "diff", "--mode", "split" }, { cwd = LazyVim.root.git() })
end

---@module "lazy"
---@module "snacks"
---@type LazySpec
return {
  "folke/snacks.nvim",
  keys = { { "<leader>gH", open_hunk, desc = "Hunk (Root Dir)" } },
}
