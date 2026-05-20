return {
	{
		"folke/snacks.nvim",
		opts = function(_, opts)
			opts.picker = opts.picker or {}
			opts.picker.enabled = false
			opts.explorer = opts.explorer or {}
			opts.explorer.enabled = false
			return opts
		end,
	},
}

