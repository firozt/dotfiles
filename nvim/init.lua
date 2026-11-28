------------------ OPTIONS -------------------
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true
vim.o.number = true
vim.o.relativenumber = true
vim.o.mouse = 'a'
vim.o.showmode = false
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250
vim.o.timeoutlen = 500
vim.o.list = true
-- vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.opt.listchars = { tab = '│ ', trail = '·', nbsp = '␣' }
vim.opt.wrap = false
vim.o.inccommand = 'split'
vim.o.scrolloff = 10
vim.o.confirm = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.o.winborder = 'rounded'

-- errors inline
vim.diagnostic.config {
	update_in_insert = true,
	severity_sort = true,
	virtual_text = true,
	jump = { float = true },
	float = { border = 'rounded' },
}

-- remove default syntax highlight, only use treestierr
vim.cmd('syntax off')

---------------- AUTO COMMANDS -------------------

-- yank highlight
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.highlight.on_yank({ timeout = 100, })
    end,
})

-- attatch treesitter
vim.api.nvim_create_autocmd('FileType', {
    callback = function() pcall(vim.treesitter.start) end,
})

---------------- PLUGIN INSTALL -----------------

vim.cmd('packadd nvim.difftool')
vim.cmd('packadd nvim.undotree')


vim.pack.add {
	-- dependencies --
	'https://github.com/nvim-lua/plenary.nvim',
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/lewis6991/gitsigns.nvim',
    -- plugins --
	'https://github.com/ellisonleao/gruvbox.nvim',
	'https://github.com/stevearc/oil.nvim',
	'https://github.com/windwp/nvim-autopairs',
	'https://github.com/christoomey/vim-tmux-navigator',
	'https://github.com/nvim-telescope/telescope.nvim',
	'https://github.com/windwp/nvim-ts-autotag',
    'https://github.com/tpope/vim-surround',
    'https://github.com/nvim-mini/mini.ai',
	{ src = 'https://github.com/theprimeagen/harpoon', branch='harpoon2' },
	-- LSP --
	{ src = 'https://github.com/saghen/blink.cmp', branch = 'v1' },
	'https://github.com/neovim/nvim-lspconfig',
	'https://github.com/mfussenegger/nvim-jdtls',
	'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/nvim-lualine/lualine.nvim',
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/mason-org/mason-lspconfig.nvim",
    "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim"
}

-------------------- PLUGIN CONFIG -----------------------

require('mini.ai').setup()
require('gitsigns').setup()

require("lualine").setup({
  options = {
    theme = "auto",
  },
  sections = {
    lualine_a = { "mode", "filename", "branch" },
    lualine_b = {},
    lualine_c = {},
    lualine_x = {},
    lualine_y = {},
    lualine_z = {
      {
        "diagnostics",
      },
      {
        "diff",
        symbols = { added = "+", modified = "~", removed = "-" },
      }
    },
  },
})


require('oil').setup({
  columns = { "icon" },
  view_options = {
    show_hidden = true,
  },
  skip_confirm_for_simple_edits = true,
})

require('nvim-autopairs').setup()

require('nvim-ts-autotag').setup()

require('blink.cmp').setup({
	fuzzy = { implementation = 'lua' },
	signature = { enabled = true, window = { border = 'rounded' } },
	completion = {
		menu = { border = 'rounded' },
		documentation = { window = { border = 'rounded' } },
	},
	keymap = { preset = 'super-tab' },
})

require('telescope').setup {
  defaults = {
    sorting_strategy = 'ascending',
    layout_strategy = 'horizontal',
    path_display = { 'truncate' },
    layout_config = {
      horizontal = {
        prompt_position = 'top',
        preview_width = 0.6,
        width = { padding = 0 },
        height = { padding = 0 },
      },
    },
    mappings = {
      i = {
        ['<C-c>'] = require('telescope.actions').close, -- remove this if you want <C-c> to do nothing
        -- OR to mirror <Esc> behavior (enter normal mode):
        ['<C-c>'] = { '<Esc>', type = 'command' },
      },
    },
  },
}

--------------------- KEYMAPS -------------------

-- harpoon keymaps
local mark = require("harpoon.mark")
local ui = require("harpoon.ui")

vim.keymap.set("n", "<leader>fa", mark.add_file)
vim.keymap.set("n", "<C-e>", ui.toggle_quick_menu)

vim.keymap.set("n", "<leader>1", function() ui.nav_file(1) end)
vim.keymap.set("n", "<leader>2", function() ui.nav_file(2) end)
vim.keymap.set("n", "<leader>3", function() ui.nav_file(3) end)
vim.keymap.set("n", "<leader>4", function() ui.nav_file(4) end)

vim.cmd.colorscheme("gruvbox")
-- vsplit
vim.keymap.set("n", "|", function()
  vim.cmd("botright vsplit")
  require("oil").open()
end, { desc = "Oil right split" })

-- new h split
vim.keymap.set("n", "_", function()
  vim.cmd("botright split") -- bottom
  require("oil").open()
end, { desc = "Oil bottom split" })

-- oil
vim.keymap.set('n', '<leader>o', '<cmd>Oil<cr>')

vim.keymap.set('n', '<leader>O', function()
  require('oil').open(vim.fn.getcwd())
end, { desc = 'Oil file browser (working directory)' })

-- alternate buffer
vim.keymap.set('n', '<leader>a', '<C-^>')

-- Move selected block down
vim.keymap.set('v', 'J', ":<C-u>'<,'>m '>+1<CR>gv=gv")

-- Move selected block up
vim.keymap.set('v', 'K', ":<C-u>'<,'>m '<-2<CR>gv=gv")

-- move between panes like tmux
vim.keymap.set('n', '<C-h>', '<C-w>h')
vim.keymap.set('n', '<C-j>', '<C-w>j')
vim.keymap.set('n', '<C-k>', '<C-w>k')
vim.keymap.set('n', '<C-l>', '<C-w>l')

-- restart nvim
vim.keymap.set('n', '<leader><C-r>', '<cmd>restart<cr>')

-- remove search highlight
vim.keymap.set("n", "<C-x>", function() vim.cmd("nohlsearch") end)


-- zz remaps
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Half page down' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Half page up' })


-- ~/.config/nvim/init.lua (at the top level, not in a filetype plugin)

-- Hover with custom border
vim.keymap.set("n", "K", function()
  vim.lsp.buf.hover({
    border = "rounded",
    focusable = true,
    max_width = 80,
    max_height = 30,
  })
end, { noremap = true, silent = true })

-- Signature help with rounded border
vim.keymap.set("n", "<C-k>", function()
  vim.lsp.buf.signature_help({
    border = "rounded",
    focusable = true,
  })
end, { noremap = true, silent = true })

-- Diagnostics with rounded border
vim.keymap.set("n", "<leader>d", function()
  vim.diagnostic.open_float({
    border = "rounded",
    focusable = true,
    max_width = 80,
  })
end, { noremap = true, silent = true })

-- telescope -- 
local builtin = require('telescope.builtin')
local gitsigns = require('gitsigns')

-- Git navigation and diffs (Space g).
vim.keymap.set('n', '<leader>gb', builtin.git_branches, { desc = 'Git branches (Enter to switch)' })
vim.keymap.set('n', '<leader>gc', builtin.git_commits, { desc = 'Git commit history' })
vim.keymap.set('n', '<leader>gC', builtin.git_bcommits, { desc = 'Git current file history' })
vim.keymap.set('n', '<leader>gd', gitsigns.diffthis, { desc = 'Git current file diff against index' })
vim.keymap.set('n', '<leader>gh', gitsigns.preview_hunk, { desc = 'Git preview hunk' })
vim.keymap.set('n', '<leader>gl', gitsigns.blame_line, { desc = 'Git blame line' })

local function git_diff(args, root)
  root = root or vim.fs.root(0, '.git') or vim.fn.getcwd()
  vim.cmd('tabnew')
  vim.fn.jobstart(vim.list_extend({ 'git', '--no-pager', 'diff', '--color=always' }, args), {
    term = true,
    cwd = root,
  })
end

vim.keymap.set('n', '<leader>gs', function()
  builtin.git_status({
    attach_mappings = function(prompt_bufnr)
      local actions = require('telescope.actions')
      local state = require('telescope.actions.state')
      actions.select_default:replace(function()
        local entry = state.get_selected_entry()
        if not entry then return end
        local root = state.get_current_picker(prompt_bufnr).cwd
        actions.close(prompt_bufnr)
        if entry.status == '??' then
          git_diff({ '--no-index', '--', '/dev/null', entry.value }, root)
        else
          git_diff({ 'HEAD', '--', entry.value }, root)
        end
      end)
      return true
    end,
  })
end, { desc = 'Git status (Enter opens diff in new tab)' })

vim.keymap.set('n', '<leader>gw', function()
  git_diff({})
end, { desc = 'Git repository unstaged diff' })
vim.keymap.set('n', '<leader>gS', function()
  git_diff({ '--cached' })
end, { desc = 'Git repository staged diff' })
vim.keymap.set('n', '<leader>gD', function()
  vim.ui.input({ prompt = 'Diff current branch against base: ', default = 'main' }, function(base)
    if base and base:match('%S') then
      git_diff({ '--end-of-options', base .. '...HEAD', '--' })
    end
  end)
end, { desc = 'Git branch diff from merge base to HEAD' })

vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = 'Find files' })
vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = 'Live grep' })
vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = 'Buffers' })
vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = 'Help tags' })

-- Telescope Workspace Errors
vim.keymap.set(
	'n',
	'<leader>se',
	function()
		builtin.diagnostics {
			severity = vim.diagnostic.severity.ERROR,
		}
	end,
	{ desc = '[S]how Workspace [E]rrors' }
)

-- Workspace Warnings
vim.keymap.set(
	'n',
	'<leader>sw',
	function()
		builtin.diagnostics {
			severity = vim.diagnostic.severity.WARN,
		}
	end,
	{ desc = '[S]earch Workspace [W]arnings' }
)

-- toggle warnings
local warnings_enabled = true

vim.keymap.set('n', '<leader>tw', function()
  warnings_enabled = not warnings_enabled

  if warnings_enabled then
    vim.diagnostic.config {
      virtual_text = true,
      underline = true,
    }
    print("Warnings enabled")
  else
    vim.diagnostic.config {
      virtual_text = { severity = vim.diagnostic.severity.ERROR },
      underline = { severity = vim.diagnostic.severity.ERROR },
    }
    print("Warnings disabled")
  end
end, { noremap = true, silent = false })

vim.keymap.set('n', '<leader>u', '<cmd>Undotree<cr>', {
  noremap = true,
  silent = true,
  desc = 'Toggle Undotree'
})


-- bg transparent
vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' })
vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'none' })
vim.api.nvim_set_hl(0, 'BlinkCmpMenu', { link = 'NormalFloat' })
vim.api.nvim_set_hl(0, 'BlinkCmpMenuBorder', { link = 'NormalFloat' })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })

------------------------- LSP SETUP -----------------------

local lsp_servers = {
	dockerls = {},
	html = {}, -- vscode-html-language-server
	cssls = {}, -- vscode-css-language-server
	jsonls = {}, -- vscode-json-language-server
	-- eslint = {}, -- vscode-eslint-language-server
	clangd = {},
	gopls = {
		settings = {
			gopls = {
				analyses = {
					unusedparams = true, -- warns about unused function parameters
					nilness = true, -- warns about possible nil dereferences
					unusedwrite = true, -- warns about values written but never read
					shadow = true, -- variable shadowing
				},
				staticcheck = true, -- enables many linter-like warnings
			},
		},
	},
	ts_ls = {
		settings = {
			typescript = {
				inlayHints = {
					includeInlayParameterNameHints = 'all',
					includeInlayParameterNameHintsWhenArgumentMatchesName = false,
					includeInlayFunctionParameterTypeHints = true,
					includeInlayVariableTypeHints = true,
					includeInlayPropertyDeclarationTypeHints = true,
					includeInlayFunctionLikeReturnTypeHints = true,
					includeInlayEnumMemberValueHints = true,
				},
			},
			javascript = {
				inlayHints = {
					includeInlayParameterNameHints = 'all',
					includeInlayFunctionParameterTypeHints = true,
					includeInlayVariableTypeHints = true,
				},
			},
		},
	},
	pyright = {
		settings = {
			python = {
				analysis = {
					typeCheckingMode = 'strict',
					autoSearchPaths = true,
					useLibraryCodeForTypes = true,
					diagnosticMode = 'workspace',
					inlayHints = {
						variableTypes = true,
						functionReturnTypes = true,
						callArgumentNames = true,
					},
				},
			},
		},
	},
	jdtls = {},
}

require("mason").setup()
require("mason-lspconfig").setup({
  automatic_enable = { exclude = { "jdtls" } },
})
require("mason-tool-installer").setup({
  ensure_installed = vim.tbl_keys(lsp_servers),
})

-- Apply mappings to every LSP client, including Java started by its ftplugin.
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspKeymaps', { clear = true }),
  callback = function(event)
    local bufnr = event.buf
      vim.keymap.set("n", "grd", vim.lsp.buf.definition,
        { buffer = bufnr, desc = "vim.lsp.buf.definition()" })
      vim.keymap.set("n", "grt", vim.lsp.buf.type_definition,
        { buffer = bufnr, desc = "vim.lsp.buf.type_definition()" })
      vim.keymap.set("n", "grf", vim.lsp.buf.format,
        { buffer = bufnr, desc = "vim.lsp.buf.format()" })
      vim.keymap.set("n", "grr", vim.lsp.buf.references,
        { buffer = bufnr, desc = "vim.lsp.buf.references()" })
      
      -- Additional useful keymaps
      vim.keymap.set("n", "gri", vim.lsp.buf.implementation,
        { buffer = bufnr, desc = "vim.lsp.buf.implementation()" })
      vim.keymap.set("n", "grn", vim.lsp.buf.rename,
        { buffer = bufnr, desc = "vim.lsp.buf.rename()" })
      vim.keymap.set("n", "gra", vim.lsp.buf.code_action,
        { buffer = bufnr, desc = "vim.lsp.buf.code_action()" })
      vim.keymap.set("n", "K", vim.lsp.buf.hover,
        { buffer = bufnr, desc = "vim.lsp.buf.hover()" })
      vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help,
        { buffer = bufnr, desc = "vim.lsp.buf.signature_help()" })
      
      -- Diagnostics
      vim.keymap.set("n", "[d", vim.diagnostic.goto_prev,
        { buffer = bufnr, desc = "Go to previous diagnostic" })
      vim.keymap.set("n", "]d", vim.diagnostic.goto_next,
        { buffer = bufnr, desc = "Go to next diagnostic" })
      vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float,
        { buffer = bufnr, desc = "Open diagnostic float" })
  end,
})

-- Java is started by ftplugin/java.lua through nvim-jdtls.
for server, config in pairs(lsp_servers) do
  vim.lsp.config(server, {
    settings = config,
  })
  if server ~= 'jdtls' then
    vim.lsp.enable(server)
  end
end

-- :TSInstall bash c cpp diff html css javascript typescript tsx lua luadoc markdown vim python json go java yaml dockerfile sql regex query scss xml csv ini toml make helm graphql http rust php
