return {
	"greggh/claude-code.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"folke/snacks.nvim",
	},
	config = function()
		require("claude-code").setup({
			window = {
				position = "vertical",
			},
		})
	end,
}
