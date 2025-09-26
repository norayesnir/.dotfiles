-- Configure blink.cmp to use Lua implementation to avoid Rust compilation issues
return {
	{
		"saghen/blink.cmp",
		opts = {
			fuzzy = {
				implementation = "lua", -- Use Lua instead of Rust to avoid compilation issues
			},
		},
	},
}