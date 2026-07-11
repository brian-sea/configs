return {
    "ibhagwan/fzf-lua",
    dependencies = {
        -- mini.icons
        'echasnovski/mini.icons'
        -- 'nvim-tree/nvim-web-devicons' 
    },
    opts = { },
    keys = {
        {
            '<leader>f', group='file', desc='Find...'
        },
        { '<leader>ff', function() require('fzf-lua').files() end,
            desc = 'Files (PWD)' 
        },
        { '<leader>fg', function() require('fzf-lua').live_grep() end,
            desc = 'Grep (PWD)' 
        },
        { '<leader>fc', function() require('fzf-lua').files({
            cwd = vim.fn.stdpath('config'),
         }) end,
            desc = 'neovim conf' 
        },
        { '<leader>f?', function() require('fzf-lua').builtin() end,
            desc = 'Fuzzy Finders' 
        },
       { '<leader>fh', function() require('fzf-lua').helptags() end,
            desc = 'Fuzzy Help' 
        },
       { '<leader>fk', function() require('fzf-lua').keymaps() end,
            desc = 'Fuzzy Keymaps' 
        },
        { '<leader>fw', function() require('fzf-lua').grep_cword() end,
            desc = 'Fuzzy Current Word' 
        },
         { '<leader>fW', function() require('fzf-lua').grep_cWORD() end,
            desc = 'Fuzzy Current WORD' 
        },
         { '<leader>fr', function() require('fzf-lua').resume() end,
            desc = 'Fuzzy Resume' 
        },
         { '<leader>fdf', function() require('fzf-lua').diagnostics_document() end,
            desc = 'Diagnostics File' 
        },
         { '<leader>fdp', function() require('fzf-lua').diagnostics_workspace() end,
            desc = 'Diagnostics Project' 
        },
        { '<leader>/', function() require('fzf-lua').lgrep_curbuf() end,
            desc = 'Fuzzy Current Buffer' 
        },
    }
}
