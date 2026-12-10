return {
	"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
			"L3MON4D3/LuaSnip",
			"j-hui/fidget.nvim",
			"hrsh7th/nvim-cmp",
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-cmdline",
		},

    config = function()
        local capabilities = vim.tbl_deep_extend(
            "force",
            {},
            vim.lsp.protocol.make_client_capabilities())

        require("fidget").setup({})
        require("mason").setup()
        require("mason-lspconfig").setup{
			ensure_installed = {
				"lua_ls",
				"clangd",
				"hyprls",
				"bashls",
				"pylsp",
				"vimls",
				"neocmake",
				"rust_analyzer",
				"docker_compose_language_service",
				"ts_ls",
				"cssls",
				"intelephense",
				"laravel_ls",
				"laravel_lsp",
				"tailwindcss",
				"qmlls",
				"fortls",
			},
		}
		vim.lsp.config("*", {
			capabilities = capabilities
		})

	-- Removes the 'undefined global "vim" error'
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					diagnostics = {
						globals = { "vim" }}}}
		})

	-- Set up nvim-cmp.
	local cmp = require'cmp'

	cmp.setup({
	snippet = {
		expand = function(args)
		require('luasnip').lsp_expand(args.body) -- For `luasnip` users.

	end,
	},
	window = {
	  -- completion = cmp.config.window.bordered(),
	  -- documentation = cmp.config.window.bordered(),
	},
	mapping = cmp.mapping.preset.insert({
		['<C-b>'] = cmp.mapping.scroll_docs(-4),
		['<C-f>'] = cmp.mapping.scroll_docs(4),
		['<C-Space>'] = cmp.mapping.complete(),
		['<C-e>'] = cmp.mapping.abort(),

	-- Accept currently selected item. Set `select` to `false` to only confirm 
	-- explicitly selected items.
--		['<CR>'] = cmp.mapping.confirm({ select = true }),
	}),
	sources = cmp.config.sources({
	  { name = 'nvim_lsp' },
	  { name = 'luasnip' }, -- For luasnip users.
	}, {
	  { name = 'buffer' },
	})
	})

	-- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
	cmp.setup.cmdline({ '/', '?' }, {
	mapping = cmp.mapping.preset.cmdline(),
	sources = {
	  { name = 'buffer' }
	}
	})

	-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
	cmp.setup.cmdline(':', {
	mapping = cmp.mapping.preset.cmdline(),
	sources = cmp.config.sources({
	  { name = 'path' }
	}, {
	  { name = 'cmdline' }
	}),
	matching = { disallow_symbol_nonprefix_matching = false }
	})

	vim.lsp.config('clangd', {
		cmd = {
			"/usr/bin/clangd",
			-- Instructs clangd to query your local compiler for valid header inclusion trees
			"--query-driver=/usr/bin/gcc,/usr/bin/clang",
			"--background-index",
		},
		init_options = {
--			fallbackFlags = { "-xc" },
		},
	capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)
	})
	vim.lsp.enable('clangd')

	vim.lsp.config('tailwindcss', {
	capabilities = require('cmp_nvim_lsp').default_capabilities()
	})
	vim.lsp.enable('tailwindcss')

	vim.lsp.config('ts_ls', {
		filetypes = {
			'javascript',
			'typescript',
			'blade',
		};
	capabilities = require('cmp_nvim_lsp').default_capabilities()
	})
	vim.lsp.enable('ts_ls')

	vim.lsp.config('fortls', {
	capabilities = require('cmp_nvim_lsp').default_capabilities()
	})
	vim.lsp.enable('fortls')

	vim.lsp.config('intelephense', {
	capabilities = require('cmp_nvim_lsp').default_capabilities()
	})
	vim.lsp.enable('intelephense')


	local arduino_capabilities = require('cmp_nvim_lsp').default_capabilities()
    arduino_capabilities.textDocument.completion.completionItem.insertReplaceSupport = false
    vim.lsp.config("arduino_language_server", {
        capabilities = arduino_capabilities,
    })
    vim.lsp.enable("arduino_language_server")

--	vim.lsp.config('<YOUR_LSP_SERVER>', {
--	capabilities = require('cmp_nvim_lsp').default_capabilities()
--	})
--	vim.lsp.enable('<YOUR_LSP_SERVER>')
	end
}
