return {
	{
		"nvim-telescope/telescope.nvim",
		tag = "0.1.8",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {
			extensions = {
				file_browser = {
					theme = "ivy",
					hijack_netrw = true,
					mappings = {
						["i"] = {},
						["n"] = {
							["<leader>E"] = ":Telescope file_browser<CR>",
						},
					},
				},
			},
		},
		config = function(_, opts)
			require("telescope").setup(opts)
			require("telescope").load_extension("file_browser")
		end,
		keys = {
			{ "<leader><leader>", require("telescope.builtin").find_files, desc = "Telescope find files" },
			{ "<C-p>", require("telescope.builtin").git_files, desc = "Telescope git files" },
			{
				"<leader>ps",
				function()
					require("telescope.builtin").grep_string({ search = vim.fn.input("Grep > ") })
				end,
				desc = "Telescope grep string",
			},
		},
	},
	{
		"nvim-telescope/telescope-file-browser.nvim",
		dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
	},
	{
		"brianhuster/live-preview.nvim",
		dependencies = { "nvim-telescope/telescope.nvim" },
		opts = {},
	},
	{
		"johmsalas/text-case.nvim",
		dependencies = { "nvim-telescope/telescope.nvim" },
		opts = {},
		config = function()
			require("textcase").setup({})
			require("telescope").load_extension("textcase")
		end,
		keys = {
			{ "ga.", "<cmd>TextCaseOpenTelescope<CR>", mode = { "n", "x" }, desc = "TextCase: Telescope" },
		},
	},
	-- {
	-- 	"ThePrimeagen/harpoon",
	-- 	branch = "harpoon2",
	-- 	dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
	-- 	config = function()
	-- 		local harpoon = require("harpoon")
	-- 		harpoon:setup({})
	--
	-- 		local conf = require("telescope.config").values
	-- 		local function toggle_telescope(harpoon_files)
	-- 			local file_paths = {}
	-- 			for _, item in ipairs(harpoon_files.items) do
	-- 				table.insert(file_paths, item.value)
	-- 			end
	-- 			require("telescope.pickers")
	-- 				.new({}, {
	-- 					prompt_title = "Harpoon",
	-- 					finder = require("telescope.finders").new_table({
	-- 						results = file_paths,
	-- 					}),
	-- 					previewer = conf.file_previewer({}),
	-- 					sorter = conf.generic_sorter({}),
	-- 				})
	-- 				:find()
	-- 		end
	--
	-- 		vim.keymap.set("n", "<leader>a", function()
	-- 			harpoon:list():add()
	-- 		end, { desc = "Harpoon: Add file" })
	-- 		vim.keymap.set("n", "<C-e>", function()
	-- 			toggle_telescope(harpoon:list())
	-- 		end, { desc = "Harpoon: Open Telescope window" })
	-- 		vim.keymap.set("n", "<C-h>", function()
	-- 			harpoon:list():select(1)
	-- 		end, { desc = "Harpoon: Navigate to file 1" })
	-- 		vim.keymap.set("n", "<C-t>", function()
	-- 			harpoon:list():select(2)
	-- 		end, { desc = "Harpoon: Navigate to file 2" })
	-- 		vim.keymap.set("n", "<C-n>", function()
	-- 			harpoon:list():select(3)
	-- 		end, { desc = "Harpoon: Navigate to file 3" })
	-- 		vim.keymap.set("n", "<C-s>", function()
	-- 			harpoon:list():select(4)
	-- 		end, { desc = "Harpoon: Navigate to file 4" })
	-- 		vim.keymap.set("n", "<C-S-P>", function()
	-- 			harpoon:list():prev()
	-- 		end, { desc = "Harpoon: Previous file" })
	-- 		vim.keymap.set("n", "<C-S-N>", function()
	-- 			harpoon:list():next()
	-- 		end, { desc = "Harpoon: Next file" })
	-- 	end,
	-- },
}
