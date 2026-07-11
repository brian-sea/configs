return {
	"rebelot/kanagawa.nvim",
	config = function()
		require('kanagawa').setup({
			compile = true,
			transparent = true,
			overrides = function(colors)
				return {
		            ["@markup.link.url.markdown_inline"] = { link = "Special" }, -- (url)
			        ["@markup.link.label.markdown_inline"] = { link = "WarningMsg" }, -- [label]
					["@markup.italic.markdown_inline"] = { link = "Exception" }, -- *italic*
					["@markup.raw.markdown_inline"] = { link = "String" }, -- `code`
					["@markup.list.markdown"] = { link = "Function" }, -- + list
					["@markup.quote.markdown"] = { link = "Error" }, -- > blockcode
				}
			end
		})
		vim.cmd('colorscheme kanagawa')
        vim.api.nvim_set_hl(0, 'Comment', {
            fg = '#D8BFD8',
            ctermfg = 182
        })
	end,

	build = function()
		vim.cmd('KanagawaCompile');
	end,
}
