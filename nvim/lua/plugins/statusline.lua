return {
	"echasnovski/mini.statusline",
	version = false,
	event = "VeryLazy",
	config = function()
		local statusline = require("mini.statusline")

		statusline.setup({
			content = {
				active = function()
					-- 1. Grab standard mini.statusline blocks
					local mode, mode_hl = statusline.section_mode({ format = "long" })
					local git = statusline.section_git({})
					local diff = statusline.section_diff({})
					local diagnostics = statusline.section_diagnostics({})
					local filename = statusline.section_filename({})
					local fileinfo = statusline.section_fileinfo({})
					local location = statusline.section_location({})

					-- 2. Pull the value from our global submode state machine
					local submode_str = vim.g.current_submode or ""

					-- 3. Modify the mode block string if a submode is running
					if submode_str ~= "" then
						mode = submode_str
						-- Changes highlight style to an alert color (e.g., Command/Orange)
						mode_hl = "MiniStatuslineModeCommand"
					end

					vim.api.nvim_create_autocmd("User", {
						pattern = "SubmodeEnterPost",
						callback = function(args)
                            vim.g.current_submode = args.data.name
							vim.cmd("redrawstatus") -- Force instant mini-statusline update
						end,
					})

					vim.api.nvim_create_autocmd("User", {
						pattern = "SubmodeLeavePost",
						callback = function(args)
                            vim.g.current_submode = nil
                            vim.cmd('redrawstatus')
						end,
					})

					-- 4. Reassemble groups using Mini's standard assembler string pattern
					return statusline.combine_groups({
						{ hl = mode_hl, strings = { mode } },
						{ hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics } },
						"%<", -- Truncation alignment point
						{ hl = "MiniStatuslineFilename", strings = { filename } },
						"%=", -- Splits items between left and right sides
						{ hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
						{ hl = mode_hl, strings = { location } },
					})
				end,
			},
		})
	end,
}
