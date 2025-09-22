return {
	"nvim-tree/nvim-tree.lua",
	version = "*",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	config = function()
		-- Disable netrw
		vim.g.loaded_netrw = 1
		vim.g.loaded_netrwPlugin = 1

		-- set termguicolors
		vim.opt.termguicolors = true

		-- set up
		require("nvim-tree").setup({
			update_focused_file = {
				enable = true,
				update_root = true, -- This will change root to current file's directory
			},
			actions = {
				change_dir = {
					enable = true,
					global = true, -- Change nvim's working directory when changing root
				},
			},
			renderer = {
				icons = {
					show = {
						file = true,
						folder = true,
						folder_arrow = true,
						git = true,
					},
				},
			},
			view = {
				width = 30,
			},
		})
	end,
}
