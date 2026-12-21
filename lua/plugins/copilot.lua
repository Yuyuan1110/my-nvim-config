return {
	{
		"olrtg/nvim-emmet",
	},

	{
		"olimorris/codecompanion.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
			"stevearc/dressing.nvim",
		},
		config = function()
			require("codecompanion").setup({
				adapters = {
					acp = {
						agy = function()
							return require("codecompanion.adapters").extend("gemini_cli", {
								name = "agy",
								formatted_name = "Antigravity (agy)",
								commands = {
									default = { "agy", "acp" },
								},
								defaults = {
									auth_method = "oauth-personal",
								},
							})
						end,
					},
				},
				strategies = {
					chat = {
						adapter = "agy",
					},
					inline = {
						adapter = {
							name = "gemini",
							model = "gemini-2.5-pro",
						},
					},
				},
			})
		end,
	},
}
