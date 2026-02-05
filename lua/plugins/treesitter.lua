return {
	{
		"nvim-treesitter/nvim-treesitter",
		opts = function(_, opts)
			-- Add languages to ensure_installed
			if opts.ensure_installed ~= "all" then
				opts.ensure_installed = opts.ensure_installed or {}
				vim.list_extend(opts.ensure_installed, {
					"typescript",
					"javascript",
					"tsx",
					"vue",
					"html",
					"css",
					"scss",
					"json",
				})
			end

			-- Disable vim parser to avoid substitute error
			opts.highlight = opts.highlight or {}
			opts.highlight.disable = opts.highlight.disable or {}
			table.insert(opts.highlight.disable, "vim")

			opts.indent = opts.indent or {}
			opts.indent.disable = opts.indent.disable or {}
			table.insert(opts.indent.disable, "vim")

			return opts
		end,
		init = function()
			-- Fix for treesitter vim parser 'substitute' node type error
			pcall(vim.treesitter.query.set, "vim", "highlights", "")
			pcall(vim.treesitter.query.set, "vim", "injections", "")

			-- Ensure Vue files get proper treesitter highlighting
			vim.treesitter.language.register("vue", "vue")

			-- Set up proper file type detection for Vue
			vim.filetype.add({
				extension = {
					vue = "vue",
				},
			})
		end,
	},
	{
		"luckasRanarison/tailwind-tools.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-telescope/telescope.nvim" },
		config = function()
			require("tailwind-tools").setup({})
		end,
	},
}
