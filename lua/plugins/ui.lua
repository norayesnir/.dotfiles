return {
	{
		"akinsho/bufferline.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			options = {
				mode = "tabs",
				animations = false,
			},
		},
	},
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"MunifTanjim/nui.nvim",
			"theprimeagen/harpoon",
		},
		opts = {
			source_selector = {
				winbar = false,
				statusline = false,
			},
			event_handlers = {
				{
					event = "file_open_requested",
					handler = function()
						require("neo-tree.command").execute({ action = "close" })
					end,
				},
			},
			filesystem = {
				components = {
					harpoon_index = function(config, node, _)
						local harpoon = require("harpoon")
						local path = node:get_id()
						local success, index = pcall(function()
							local list = harpoon:list()
							for i, item in ipairs(list.items) do
								if item.value == path then
									return i
								end
							end
							return nil
						end)
						if success and index and index > 0 then
							return {
								text = string.format("%d ", index),
								highlight = config.highlight or "NeoTreeDirectoryIcon",
							}
						else
							return {
								text = " ",
							}
						end
					end,
				},
				renderers = {
					file = {
						{ "icon" },
						{ "name", use_git_status_colors = true },
						{ "harpoon_index" },
						{ "diagnostics" },
						{ "git_status", highlight = "NeoTreeDimText" },
					},
				},
			},
		},
	},
	{
		"Pocco81/true-zen.nvim",
		config = function()
			require("true-zen").setup({})
		end,
	},
}
