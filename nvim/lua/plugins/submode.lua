return {
    "pogyomo/submode.nvim",
    lazy = true,
    -- (recommended) specify version to prevent unexpected change.
    -- version = "6.0.0",
    init = function()
        local submode = require('submode')
        submode.create('Window', {
            mode = 'n',
            enter = "<leader>w",
            leave = { "q", "<ESC>" },
            default = function(register)
                register("<Left>", "<C-w>h")
                register("<Down>", "<C-w>j")
                register("<Up>", "<C-w>k")
                register("<Right>", "<C-w>l")

                register("<C-Up>", ":resize +5<CR>")
                register("<C-Down>", ":resize -5<CR>")
                register("<C-Left>", ":vertical resize +5<CR>")
                register("<C-Right>", ":vertical resize -5<CR>")

                register("-",":split<CR>")
                register("=", ":vsplit<CR>")
            end
        })


    end
}
