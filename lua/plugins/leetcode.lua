return{
	"kawre/leetcode.nvim",
	build = ":TSUpdate html", -- if you have `nvim-treesitter` installed
	dependencies = {
		"nvim-telescope/telescope.nvim",
		-- "ibhagwan/fzf-lua",
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
	},
	opts = {
		-- configuration goes here
--		plugins = {
--			non_standalone = true,
--		},
		lang = "c",
		storage = {
			home = vim.fn.expand("$HOME/work/leetcode-log/local"),
		},
	},

}
