return {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function()
        local configs = require('nvim-treesitter')
        configs.setup({
            ensure_installed = {"c", "c++", "lua", 'luadoc', "vim", "vimdoc", "query", "css", "html", "svelte", 'typescript', 'javascript', 'pyright', 'markdown', 'markdown_inline', 'diff', 'ecma', 'html_tags', 'jsx', 'latex', 'mermaid', 'tsx', 'scss', 'vue', 'regex'},
            -- auto_install = true,
            sync_install = true,
            auto_install = true,
            highlight = { enable = true },
            indent = { enable = true },
        })
    end
}
