-- NvimTree configuration
require("nvim-tree").setup({

on_attach = function(bufnr)
  local api = require("nvim-tree.api")
  api.config.mappings.default_on_attach(bufnr)

  local function has_editor_win()
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      local b = vim.api.nvim_win_get_buf(win)
      if vim.bo[b].filetype ~= "NvimTree" and vim.bo[b].buftype ~= "terminal" then
        return true
      end
    end
    return false
  end

  vim.keymap.set("n", "<CR>", function()
    local node = api.tree.get_node_under_cursor()
    if node and node.type == "file" and not has_editor_win() then
      vim.cmd("rightbelow vnew") -- splits from the tree window, so it stays above the terminal
      vim.cmd("wincmd p")        -- back to the tree
    end
    api.node.open.edit()
  end, { buffer = bufnr, nowait = true })
end,

  view = {
    width = 30,
    adaptive_size = true,
  },
  renderer = {
    group_empty = true,
    icons = {
      show = {
        file = true,
        folder = true,
        folder_arrow = true,
        git = true,
      },
    },
  },
  filters = {
    dotfiles = false,
    custom = { "^.git$" }
  },
  git = {
    enable = true,
    ignore = false,
    timeout = 500,
  },

  actions = {
  open_file = {
    quit_on_open = false,
    resize_window = true,
    window_picker = {
      enable = true,
      exclude = {
        filetype = { "notify", "qf", "diff", "fugitive", "fugitiveblame" },
        buftype = { "nofile", "terminal", "help" },
      },
    },
  },
},
})
