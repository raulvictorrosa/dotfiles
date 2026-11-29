-- LazyVim maps this key to `diffthis`, which only opens: it has no toggle, and closing its window
-- by hand leaves the old-version buffer in the bufferline. Pressing the key again wipes that buffer.
-- Unsaved edits in it are kept (saving that buffer changes the stage).
local function toggle_diff()
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.wo[win].diff and vim.startswith(vim.api.nvim_buf_get_name(buf), "gitsigns://") then
      if not pcall(vim.api.nvim_buf_delete, buf, {}) then
        vim.notify("The diff buffer has unsaved changes", vim.log.levels.WARN)
      end
      return
    end
  end
  require("gitsigns").diffthis()
end

local key = "<leader>ghd"
local desc = "Toggle Diff This"

---@module "lazy"
---@module "gitsigns"
---@type LazySpec
return {
  "lewis6991/gitsigns.nvim",
  -- The global mapping covers the old-version window, where gitsigns does not attach.
  keys = { { key, toggle_diff, desc = desc } },
  -- LazyVim maps this key per buffer in on_attach, so it has to be replaced there too.
  opts = function(_, opts)
    local on_attach = opts.on_attach
    opts.on_attach = function(buffer)
      if on_attach then
        on_attach(buffer)
      end
      vim.keymap.set("n", key, toggle_diff, { buffer = buffer, desc = desc })
    end
  end,
}
