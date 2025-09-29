-- local M = {}
-- -- Open mini.files in the current directory
-- vim.keymap.set("n", "<leader>ee", function()
-- 	require("mini.files").open()
-- end, { desc = "Toggle mini file explorer" })
--
-- -- Open mini.files at current file's location
-- vim.keymap.set("n", "<leader>ef", function()
-- 	local mf = require("mini.files")
-- 	mf.open(vim.api.nvim_buf_get_name(0), false)
-- 	mf.reveal_cwd()
-- end, { desc = "Explore current file location" })
--
-- -- black python formatting
-- vim.keymap.set("n", "<leader>fmp", ":silent !black %<cr>")
--
-- -- === Compiler.nvim Keybindings ===
-- vim.api.nvim_set_keymap("n", "<F6>", "<cmd>CompilerOpen<CR>", { noremap = true, silent = true })
--
-- vim.api.nvim_set_keymap("n", "<S-F6>", "<cmd>CompilerStop<CR><cmd>CompilerRedo<CR>", { noremap = true, silent = true })
--
-- vim.api.nvim_set_keymap("n", "<S-F7>", "<cmd>CompilerToggleResults<CR>", { noremap = true, silent = true })
--
-- --Dap
-- M.dap = {
-- 	plugin = true,
-- 	n = {
-- 		["<leader>db"] = {
-- 			"<cmd> DapToggleBreakpoint <CR>",
-- 			"Add breakpoint at line",
-- 		},
-- 		["<leader>dr"] = {
-- 			"<cmd> DapContinue <CR>",
-- 			"Start or continue the debugger",
-- 		},
-- 	},
-- }
-- return M
--
local M = {}

-- === vim binds ===
vim.keymap.set("n", "<leader>v", ":vsplit<CR>", { desc = "Vertical split" })
--    === lazy ===
vim.keymap.set("n", "<leader>lz", "<cmd>Lazy<CR>", { desc = "Open Lazy plugin manager" })

-- === Mini.files ===
vim.keymap.set("n", "<leader>ee", function()
	require("mini.files").open()
end, { desc = "Toggle mini file explorer" })

vim.keymap.set("n", "<leader>ef", function()
	local mf = require("mini.files")
	mf.open(vim.api.nvim_buf_get_name(0), false)
	mf.reveal_cwd()
end, { desc = "Explore current file location" })

-- === Python Formatting ===
vim.keymap.set("n", "<leader>fmp", ":silent !black %<CR>", { desc = "Format Python file with Black" })

-- === Compiler.nvim ===
vim.keymap.set("n", "<F6>", "<cmd>CompilerOpen<CR>", { desc = "Open Compiler UI", silent = true })
vim.keymap.set(
	"n",
	"<S-F6>",
	"<cmd>CompilerStop<CR><cmd>CompilerRedo<CR>",
	{ desc = "Redo last compile", silent = true }
)
vim.keymap.set("n", "<S-F7>", "<cmd>CompilerToggleResults<CR>", { desc = "Toggle compiler results", silent = true })

-- === DAP (Debug Adapter Protocol) ===
M.dap = {
	plugin = true,
	n = {
		["<leader>db"] = {
			"<cmd>DapToggleBreakpoint<CR>",
			"Toggle breakpoint",
		},
		["<leader>dr"] = {
			"<cmd>DapContinue<CR>",
			"Start or continue debugging",
		},
	},
}

return M
