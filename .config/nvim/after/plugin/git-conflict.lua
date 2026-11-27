-- 1. Define dark, high-contrast colors for conflicts
vim.api.nvim_set_hl(0, "MyConflictIncoming", { bg = "#1e3a29" })
vim.api.nvim_set_hl(0, "MyConflictIncomingLabel", { bg = "#2b543b", fg = "#ffffff", bold = true })

vim.api.nvim_set_hl(0, "MyConflictCurrent", { bg = "#1c3849" })
vim.api.nvim_set_hl(0, "MyConflictCurrentLabel", { bg = "#264f69", fg = "#ffffff", bold = true })

-- 2. Point git-conflict to those custom groups
require("git-conflict").setup({
	default_mappings = true,
	default_commands = true,
	disable_diagnostics = false,
	list_opener = "copen",
	highlights = {
		incoming = "MyConflictIncoming",
		current = "MyConflictCurrent",
	},
})


-- Default Keymaps for git-conflict.nvim
-- These are active only when `default_mappings = true`
-- No <leader>, just direct key presses in conflicted buffers:

-- ]x  → Jump to next conflict
-- [x  → Jump to previous conflict

-- co  → Choose ours (your current branch)
-- ct  → Choose theirs (incoming branch)
-- cb  → Choose both
-- c0  → Choose none
-- cx  → Mark conflict as resolved (after resolving sections)

--[[ require("git-conflict").setup({
	default_mappings = true,
	default_commands = true,
	disable_diagnostics = false,
	list_opener = "copen",
	highlights = {
		incoming = "DiffAdd",
		current = "DiffText",
	},
}) ]]

