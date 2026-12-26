return {
	-- {
	-- 	"bjarneo/ash.nvim",
	-- 	priority = 1000,
	-- 	config = function()
	-- 		vim.cmd([[colorscheme ash]])
	-- 		vim.cmd("hi Normal guibg=NONE ctermbg=NONE")
	-- 		vim.cmd("hi LineNr guibg=NONE ctermbg=NONE")
	-- 		vim.cmd("hi DiagnosticFloatingError guifg=#ff8080")
	-- 		vim.cmd("hi DiagnosticFloatingWarn guifg=#ffc799")
	-- 		vim.cmd("hi DiagnosticFloatingInfo guifg=#80aaff")
	-- 		vim.cmd("hi DiagnosticFloatingHint guifg=#a0a0a0")
	--
	-- 		-- add diagnostic underlines
	-- 		vim.cmd("hi DiagnosticUnderlineError guisp=#ff8080 gui=undercurl")
	-- 		vim.cmd("hi DiagnosticUnderlineWarn guisp=#ffc799 gui=undercurl")
	-- 		vim.cmd("hi DiagnosticUnderlineInfo guisp=#80aaff gui=undercurl")
	-- 		vim.cmd("hi DiagnosticUnderlineHint guisp=#a0a0a0 gui=undercurl")
	--
	-- 		-- modifications
	-- 		vim.cmd("hi @string guifg=#7EAB8E")
	-- 		vim.cmd("hi @lsp.type.function guifg=#FFBE89")
	-- 		vim.cmd("hi @lsp.typemod.function.declaration guifg=#FFBE89")
	-- 		vim.cmd("hi @function guifg=#FFBE89")
	-- 		vim.cmd("hi @function.call guifg=#FFBE89")
	--
	-- 		-- Terminal colors (16 ANSI colors)
	-- 		vim.g.terminal_color_0 = "#000000" -- black
	-- 		vim.g.terminal_color_1 = "#ff8080" -- red (git deletions)
	-- 		vim.g.terminal_color_2 = "#7EAB8E" -- green (git additions, strings)
	-- 		vim.g.terminal_color_3 = "#FFBE89" -- yellow/orange (functions)
	-- 		vim.g.terminal_color_4 = "#80aaff" -- blue (info)
	-- 		vim.g.terminal_color_5 = "#c792ea" -- magenta/purple
	-- 		vim.g.terminal_color_6 = "#89ddff" -- cyan
	-- 		vim.g.terminal_color_7 = "#cccccc" -- white/gray
	-- 		vim.g.terminal_color_8 = "#555555" -- bright black (gray)
	-- 		vim.g.terminal_color_9 = "#ff8080" -- bright red
	-- 		vim.g.terminal_color_10 = "#7EAB8E" -- bright green
	-- 		vim.g.terminal_color_11 = "#ffc799" -- bright yellow (warnings)
	-- 		vim.g.terminal_color_12 = "#80aaff" -- bright blue
	-- 		vim.g.terminal_color_13 = "#c792ea" -- bright magenta
	-- 		vim.g.terminal_color_14 = "#89ddff" -- bright cyan
	-- 		vim.g.terminal_color_15 = "#ffffff" -- bright white
	-- 	end,
	-- },
	-- {
	-- 	"zenbones-theme/zenbones.nvim",
	-- 	dependencies = "rktjmp/lush.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		local palette = require("zenbones.palette")
	-- 		vim.cmd("colorscheme zenbones")
	--
	-- 		-- remove bold from all highlights
	-- 		local function remove_bold_from_all()
	-- 			local groups = vim.fn.getcompletion("", "highlight")
	-- 			for _, group in ipairs(groups) do
	-- 				local hl = vim.api.nvim_get_hl(0, { name = group })
	-- 				if hl.bold then
	-- 					hl.bold = false
	-- 					vim.api.nvim_set_hl(0, group, hl)
	-- 				end
	-- 			end
	-- 		end
	-- 		remove_bold_from_all()
	--
	-- 		vim.cmd("hi Normal guibg=NONE ctermbg=NONE")
	-- 		vim.cmd("hi LineNr guibg=NONE ctermbg=NONE")
	-- 		vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#000000" })
	--
	-- 		local bg = vim.o.background
	-- 		local leaf_color = palette[bg].leaf.hex
	--
	-- 		vim.api.nvim_set_hl(0, "@string", { fg = leaf_color })
	-- 		vim.api.nvim_set_hl(0, "String", { fg = leaf_color })
	-- 	end,
	-- },
	-- {
	-- 	"oskarnurm/koda.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		local function strip_all_bold()
	-- 			local groups = vim.api.nvim_get_hl(0, {})
	-- 			for name, def in pairs(groups) do
	-- 				if def.bold then
	-- 					def.bold = false
	-- 					vim.api.nvim_set_hl(0, name, def)
	-- 				end
	-- 			end
	-- 		end
	-- 		require("koda").setup({
	-- 			styles = {
	-- 				functions = { bold = false },
	-- 				keywords = {},
	-- 				comments = { italic = true },
	-- 				strings = {},
	-- 				constants = {}, -- includes numbers, booleans
	-- 			},
	-- 			colors = {
	-- 				bg = "#000000",
	-- 				fg = "#b0b0b0",
	-- 				dim = "#000000",
	-- 				line = "#272727",
	-- 				keyword = "#777777",
	-- 				comment = "#50585d",
	-- 				border = "#272727",
	-- 				emphasis = "#ffffff",
	-- 				-- func = "#ffffff",
	-- 				func = "#96a6c8",
	-- 				type = "#95a99f",
	-- 				string = "#819B69",
	-- 				const = "#d9ba73",
	-- 				highlight = "#458ee6",
	-- 				info = "#8ebeec",
	-- 				success = "#86cd82",
	-- 				warning = "#d9ba73",
	-- 				danger = "#ff7676",
	-- 				green = "#14ba19",
	-- 				orange = "#f54d27",
	-- 				red = "#701516",
	-- 				pink = "#f2a4db",
	-- 				cyan = "#5abfb5",
	-- 			},
	-- 			on_highlights = function(hl, colors)
	-- 				for _, spec in pairs(hl) do
	-- 					if type(spec) == "table" then
	-- 						spec.bold = false
	-- 					end
	-- 				end
	--
	-- 				hl["@lsp.typemod.class.globalScope.c"] = { link = "Type" }
	-- 				hl["@property.c"] = { fg = "#565f73" }
	-- 				hl["@lsp.type.property.c"] = { fg = "#565f73" }
	-- 				hl["@lsp.typemod.property.classScope.c"] = { fg = "#565f73" }
	-- 				hl.Whitespace = { fg = colors.line } -- #272727
	-- 				hl.CursorLine = { bg = "#101010" }
	-- 				hl.WinSeparator = { fg = "#101010", bg = "#000000" }
	-- 			end,
	-- 		})
	-- 		vim.cmd("colorscheme koda")
	-- 		strip_all_bold()
	-- 		vim.api.nvim_create_autocmd("ColorScheme", {
	-- 			callback = strip_all_bold,
	-- 		})
	-- 		vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { undercurl = true, sp = "#ff7676" })
	-- 		vim.api.nvim_set_hl(0, "DiagnosticUnderlineWarn", { undercurl = true, sp = "#d9ba73" })
	-- 		vim.api.nvim_set_hl(0, "DiagnosticUnderlineInfo", { undercurl = true, sp = "#8ebeec" })
	-- 		vim.api.nvim_set_hl(0, "DiagnosticUnderlineHint", { undercurl = true, sp = "#8ebeec" })
	-- 		local diagnostic_hl = {
	-- 			Error = { fg = "#ff7676", bg = "#3a0000" },
	-- 			Warn = { fg = "#d9ba73", bg = "#3d3417" },
	-- 			Info = { fg = "#8ebeec", bg = "#1b2a3a" },
	-- 			Hint = { fg = "#8ebeec", bg = "#1b2a3a" },
	-- 		}
	-- 		for severity, spec in pairs(diagnostic_hl) do
	-- 			vim.api.nvim_set_hl(0, "DiagnosticLine" .. severity, { bg = spec.bg })
	-- 			vim.api.nvim_set_hl(0, "DiagnosticVirtualText" .. severity, spec)
	-- 		end
	-- 	end,
	-- },
	-- 	{
	-- 		"blazkowolf/gruber-darker.nvim",
	-- 		lazy = false,
	-- 		priority = 1000,
	-- 		config = function()
	-- 			-- Preserve cursor settings.
	-- 			local guicursor = vim.o.guicursor
	-- 			local cursor_hl = {}
	-- 			for _, group in ipairs({ "Cursor", "lCursor", "CursorIM", "TermCursor" }) do
	-- 				cursor_hl[group] = vim.api.nvim_get_hl(0, {
	-- 					name = group,
	-- 					link = false,
	-- 				})
	-- 			end
	--
	-- 			require("gruber-darker").setup({
	-- 				bold = false,
	-- 				italic = {
	-- 					strings = false,
	-- 					comments = true,
	-- 					folds = false,
	-- 				},
	-- 			})
	--
	-- 			-- Koda yellow and string green, with a black background.
	-- 			local Color = require("gruber-darker.color")
	-- 			local palette = require("gruber-darker.palette")
	-- 			palette.yellow = Color.new(0xd9ba73)
	-- 			palette.green = Color.new(0x819b69)
	-- 			-- palette.brown = Color.new(0x50585d)
	-- 			palette.brown = palette["bg+3"]
	-- 			palette.bg = Color.new(0x000000)
	--
	-- 			vim.cmd.colorscheme("gruber-darker")
	-- 			vim.cmd([[
	-- 	hi Normal guibg=#000000 ctermbg=0
	-- 	hi NormalNC guibg=#000000 ctermbg=0
	-- 	hi NormalFloat guibg=#000000 ctermbg=0
	-- 	hi FloatBorder guibg=#000000 ctermbg=0
	-- 	hi LineNr guibg=#000000 ctermbg=0
	-- ]])
	--
	-- 			-- Dim whitespace dots.
	-- 			vim.api.nvim_set_hl(0, "Whitespace", {
	-- 				fg = "#272727",
	-- 			})
	--
	-- 			-- Full-width error background.
	-- 			vim.api.nvim_set_hl(0, "DiagnosticLineError", {
	-- 				bg = "#3a0000",
	-- 			})
	--
	-- 			-- Matching error-message background.
	-- 			vim.api.nvim_set_hl(0, "DiagnosticVirtualTextError", {
	-- 				fg = "#ff7676",
	-- 				bg = "#3a0000",
	-- 			})
	--
	-- 			vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", {
	-- 				undercurl = true,
	-- 				sp = "#ff7676",
	-- 			})
	--
	-- 			vim.diagnostic.config({
	-- 				signs = {
	-- 					linehl = {
	-- 						[vim.diagnostic.severity.ERROR] = "DiagnosticLineError",
	-- 					},
	-- 				},
	-- 			})
	--
	-- 			-- Restore cursor settings.
	-- 			vim.o.guicursor = guicursor
	-- 			for group, spec in pairs(cursor_hl) do
	-- 				vim.api.nvim_set_hl(0, group, spec)
	-- 			end
	--
	-- 			-- Keep the kitty palette in sync with this colorscheme.
	-- 			local kitty = require("0x6A6471.kitty")
	-- 			kitty.setup()
	-- 			kitty.generate()
	-- 		end,
	-- 	},
	{
		"kryptamine/gruber-darker-renaissance",
		lazy = false,
		priority = 1000,
		config = function()
			-- Darken a "#rrggbb" color toward black by `factor` (0..1).
			local function shade(hex, factor)
				local r, g, b = tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16)
				return string.format(
					"#%02x%02x%02x",
					math.floor(r * factor),
					math.floor(g * factor),
					math.floor(b * factor)
				)
			end

			require("gruber-darker-renaissance").setup({
				bold = false,
				italic = {
					strings = false,
					comments = false,
					folds = false,
				},
				on_highlights = function(highlights, colors)
					-- Tinted full-line background + matching virtual text per severity,
					-- like the old gruber-darker setup.
					for name, color in pairs(colors.diag) do
						local level = name:sub(1, 1):upper() .. name:sub(2)
						local bg = shade(color, 0.22)
						highlights["DiagnosticLine" .. level] = { bg = bg }
						highlights["DiagnosticVirtualText" .. level] = { fg = color, bg = bg }
					end
				end,
			})
			vim.cmd.colorscheme("gruber-darker-renaissance")
		end,
	},
}
