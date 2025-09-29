return {
	"folke/trouble.nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
		"folke/todo-comments.nvim",
	},
	cmd = "Trouble",
	keys = {
		{ "<leader>xw", "<cmd>Trouble diagnostics toggle<CR>", desc = "Workspace diagnostics", mode = "n" },
		{ "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Document diagnostics", mode = "n" },
		{ "<leader>xq", "<cmd>Trouble quickfix toggle<CR>", desc = "Quickfix list", mode = "n" },
		{ "<leader>xl", "<cmd>Trouble loclist toggle<CR>", desc = "Location list", mode = "n" },
		{ "<leader>xt", "<cmd>Trouble todo toggle<CR>", desc = "TODOs", mode = "n" },
	},
	opts = {
		focus = true,
		modes = {
			lsp = {
				win = { position = "right" },
			},
		},
	},
	init = function()
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "Trouble",
			callback = function()
				vim.keymap.set("n", "<esc>", "<cmd>TroubleClose<CR>", { buffer = true })
			end,
		})
	end,
}
