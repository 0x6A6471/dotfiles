return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"saghen/blink.cmp",
		{ "j-hui/fidget.nvim", tag = "legacy" },
		"stevearc/conform.nvim",
	},
	config = function()
		local capabilities = require("blink.cmp").get_lsp_capabilities()
		vim.lsp.document_color.enable(false)
		vim.diagnostic.config({
			signs = {
				linehl = {
					[vim.diagnostic.severity.ERROR] = "DiagnosticLineError",
					[vim.diagnostic.severity.WARN] = "DiagnosticLineWarn",
					[vim.diagnostic.severity.INFO] = "DiagnosticLineInfo",
					[vim.diagnostic.severity.HINT] = "DiagnosticLineHint",
				},
			},
			virtual_text = {
				virt_text_pos = "eol_right_align",
				spacing = 1,
				prefix = "",
				-- severity = { min = vim.diagnostic.severity.ERROR },
			},
		})

		vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
			pattern = "*.mlx",
			command = "setlocal filetype=ocaml_mlx",
		})

		local on_attach = function(client, bufner)
			local opts = { buffer = bufner, remap = false }
			vim.keymap.set("n", "gd", function()
				vim.lsp.buf.definition()
			end, opts)
			vim.keymap.set("n", "K", function()
				vim.g.syntax_on = nil
				vim.lsp.buf.hover({ border = "single" })
			end, opts)
			vim.keymap.set("n", "<leader>vws", function()
				vim.lsp.buf.workspace_symbol()
			end, opts)
			vim.keymap.set("n", "<leader>vd", function()
				vim.diagnostic.open_float({ border = "single" })
			end, opts)
			vim.keymap.set("n", "[d", function()
				vim.diagnostic.goto_next()
			end, opts)
			vim.keymap.set("n", "]d", function()
				vim.diagnostic.goto_prev()
			end, opts)
			vim.keymap.set("n", "<leader>vca", function()
				vim.lsp.buf.code_action()
			end, opts)
			vim.keymap.set("n", "<leader>vrr", function()
				vim.lsp.buf.references()
			end, opts)
			vim.keymap.set("n", "<leader>rn", function()
				vim.lsp.buf.rename()
			end, opts)
		end

		vim.lsp.config("biome", {
			capabilities = capabilities,
			on_attach = on_attach,
			offset_encoding = "utf-16",
		})

		vim.lsp.enable("biome")

		vim.lsp.config("clangd", {
			capabilities = capabilities,
			on_attach = function(client, bufnr)
				vim.diagnostic.config({ update_in_insert = true }, vim.lsp.diagnostic.get_namespace(client.id))
				on_attach(client, bufnr)
			end,
			cmd = {
				"/usr/bin/clangd",
				"--query-driver=" .. vim.env.HOME .. "/.espressif/tools/xtensa-esp-elf/**/bin/xtensa-esp32s3-elf-gcc",
			},
		})

		vim.lsp.config("cssls", {
			capabilities = capabilities,
			on_attach = on_attach,
		})

		vim.lsp.config("html", {
			capabilities = capabilities,
			on_attach = on_attach,
		})

		vim.lsp.config("elixirls", {
			capabilities = capabilities,
			on_attach = on_attach,
		})

		vim.lsp.config("lua_ls", {
			capabilities = capabilities,
			on_attach = on_attach,
			settings = {
				Lua = {
					diagnostics = {
						globals = { "vim" },
					},
					workspace = {
						checkThirdParty = false,
						library = {
							[vim.fn.expand("$VIMRUNTIME/lua")] = true,
							[vim.fn.stdpath("config") .. "/lua"] = true,
						},
					},
				},
			},
			root_dir = function()
				return vim.fn.stdpath("config")
			end,
		})

		vim.lsp.config("superhtml", {
			handlers = {
				["textDocument/publishDiagnostics"] = function(err, result, ctx)
					if result then
						result.diagnostics = vim.tbl_filter(function(diagnostic)
							return diagnostic.code ~= "html_elements_cant_self_close"
						end, result.diagnostics)
					end
					vim.lsp.diagnostic.on_publish_diagnostics(err, result, ctx)
				end,
			},
		})

		vim.lsp.config("ocamllsp", {
			capabilities = capabilities,
			on_attach = on_attach,
			get_language_id = function(_, filetype)
				if filetype == "ocaml_mlx" then
					return "ocaml"
				end
				return filetype
			end,
			filetypes = {
				"ocaml",
				"ocaml_interface",
				"ocaml_mlx",
				"reason",
			},
			server_capabilities = {
				semanticTokensProvider = false,
			},
		})

		local svelte_on_attach = vim.lsp.config.svelte.on_attach
		vim.lsp.config("svelte", {
			capabilities = capabilities,
			on_attach = function(client, bufnr)
				if svelte_on_attach then
					svelte_on_attach(client, bufnr)
				end
				on_attach(client, bufnr)
			end,
		})

		vim.lsp.config("tailwindcss", {
			capabilities = capabilities,
			on_attach = on_attach,
			settings = {
				tailwindCSS = {
					colorDecorators = false,
					experimental = {
						classRegex = { [[\.className\s*=\s*["'`]([^"'`]*)]] },
					},
				},
			},
			-- Anchor the server to the workspace root so monorepos spawn a single
			-- Tailwind client instead of one per package (package.json w/ tailwind).
			root_dir = function(bufnr, on_dir)
				local root = vim.fs.root(bufnr, {
					".git",
					"turbo.json",
					"nx.json",
					"pnpm-workspace.yaml",
					"yarn.lock",
					"pnpm-lock.yaml",
					"package-lock.json",
					"bun.lock",
					"bun.lockb",
				}) or vim.fs.root(bufnr, {
					"tailwind.config.js",
					"tailwind.config.cjs",
					"tailwind.config.mjs",
					"tailwind.config.ts",
					"postcss.config.js",
					"postcss.config.cjs",
					"postcss.config.mjs",
					"postcss.config.ts",
				})
				if root then
					on_dir(root)
				end
			end,
		})

		-- vim.lsp.config("ts_ls", {
		-- 	capabilities = capabilities,
		-- 	on_attach = on_attach,
		-- })
		vim.lsp.config("vtsls", {
			capabilities = capabilities,
			on_attach = on_attach,
			settings = {
				-- tsserver options belong under `typescript.tsserver`
				-- (`vtsls.tsserver` only supports globalPlugins).
				typescript = {
					tsserver = {
						-- Avoid spawning a second, syntax-only tsserver per project.
						useSyntaxServer = "never",
					},
				},
				vtsls = {
					autoUseWorkspaceTsdk = true,
				},
			},
		})

		vim.lsp.enable("clangd")
		vim.lsp.enable("cssls")
		vim.lsp.enable("html")
		vim.lsp.enable("elixirls")
		vim.lsp.enable("lua_ls")
		vim.lsp.enable("ocamllsp")
		vim.lsp.enable("superhtml")
		vim.lsp.enable("tailwindcss")
		vim.lsp.enable("svelte")
		-- vim.lsp.enable("ts_ls")
		vim.lsp.enable("vtsls")
	end,
}
