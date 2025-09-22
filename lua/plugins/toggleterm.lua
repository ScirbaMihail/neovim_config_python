return {
	"akinsho/toggleterm.nvim",
	version = "*",
	config = function()
		require("toggleterm").setup({
			size = 20,
			open_mapping = [[<c-\>]], -- Ctrl+\ to toggle terminal
			hide_numbers = true,
			shade_terminals = true,
			shading_factor = 2,
			start_in_insert = false,
			insert_mappings = true,
			persist_size = true,
			direction = "horizontal", -- 'vertical' | 'horizontal' | 'tab' | 'float'
			close_on_exit = true,
			shell = vim.o.shell,
			float_opts = {
				border = "curved",
			},
		})
	end,
}
