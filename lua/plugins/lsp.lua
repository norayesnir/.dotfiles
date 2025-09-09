return {
	{
		"williamboman/mason.nvim",
		opts = {
			ensure_installed = {
				"typescript-language-server",
				"vue-language-server",
				"html-lsp",
				"css-lsp",
				"eslint-lsp",
				"sonarlint-language-server",
			},
		},
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig" },
	},
	{
		"neovim/nvim-lspconfig",
		opts = {
			servers = {
				volar = {
					root_dir = vim.fn.getcwd(),
					filetypes = { "vue", "javascript", "typescript", "javascriptreact", "typescriptreact", "json" },
					init_options = {
						typescript = {
							tsdk = vim.fn.getcwd() .. "/node_modules/typescript/lib",
							extraFileExtensions = { ".vue" },
						},
						prettier = {
							configFilePath = vim.fn.getcwd() .. "/prettier.config.js",
						},
					},
					flags = { debounce_text_changes = 200 },
				},
				ts_ls = {
					init_options = {
						plugins = {
							{
								name = "@vue/typescript-plugin",
								location = vim.fn.stdpath("data")
									.. "/mason/packages/vue-language-server/node_modules/@vue/language-server",
								languages = { "vue" },
							},
						},
					},
					settings = {
						typescript = {
							tsconfigPath = vim.fn.getcwd() .. "/tsconfig.json",
							inlayHints = {
								includeInlayParameterNameHints = "all",
								includeInlayParameterNameHintsWhenArgumentMatchesName = true,
								includeInlayFunctionParameterTypeHints = true,
								includeInlayVariableTypeHints = true,
								includeInlayVariableTypeHintsWhenTypeMatchesName = true,
								includeInlayPropertyDeclarationTypeHints = true,
								includeInlayFunctionLikeReturnTypeHints = true,
								includeInlayEnumMemberValueHints = true,
							},
						},
						prettier = {
							configFilePath = vim.fn.getcwd() .. "/prettier.config.js",
						},
					},
				},
				html = {},
				cssls = {},
				eslint = {
					root_dir = vim.fn.getcwd(),
					settings = {
						eslint = {
							configFile = vim.fn.getcwd() .. "/eslint.config.mjs",
						},
						prettier = {
							configFilePath = vim.fn.getcwd() .. "/prettier.config.js",
						},
					},
					flags = { debounce_text_changes = 150 },
				},
				emmet_ls = {
					flags = { debounce_text_changes = 150 },
				},
				sonarlint = {
					root_dir = vim.fn.getcwd(),
					settings = {
						sonarlint = {
							analyzerProperties = vim.fn.getcwd() .. "/sonar-project.properties",
						},
					},
				},
			},
		},
	},
}
