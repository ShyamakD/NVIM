return {
	"darkvoid-theme/darkvoid.nvim",
	lazy = false,
	priority = 1000,

	config = function()
		require("darkvoid").setup({
			transparent = true,
			glow = true,
		})

		vim.cmd.colorscheme("darkvoid")

		-- Extra transparency enforcement
		vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
		vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
		vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
		vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })
	end,
}
