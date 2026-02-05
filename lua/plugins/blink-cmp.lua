-- Configure blink.cmp to use Lua implementation to avoid Rust compilation issues
return {
	{
		"saghen/blink.cmp",
		opts = {
			fuzzy = {
				implementation = "lua", -- Use Lua instead of Rust to avoid compilation issues
			},
			completion = {
				list = {
					selection = {
						preselect = false, -- Don't auto-select first item
						auto_insert = false, -- Don't auto-insert text
					},
				},
			},
			keymap = {
				["<CR>"] = { "accept", "fallback" }, -- Only accept if explicitly selected, otherwise newline
			},
		},
	},
}