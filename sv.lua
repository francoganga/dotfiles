local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)
local plugins = {
    "tpope/vim-fugitive",
    {"tamago324/lir.nvim", config = function()
        local actions = require'lir.actions'
        local mark_actions = require 'lir.mark.actions'
        local clipboard_actions = require'lir.clipboard.actions'

        require'lir'.setup {
            show_hidden_files = true,
            ignore = {}, -- { ".DS_Store" "node_modules" } etc.
            devicons = {
                enable = true
            },
            mappings = {
                ['l']     = actions.edit,
                ['<C-s>'] = actions.split,
                ['<C-v>'] = actions.vsplit,
                ['<C-t>'] = actions.tabedit,

                ['h']     = actions.up,
                ['q']     = actions.quit,

                ['K']     = actions.mkdir,
                ['N']     = actions.newfile,
                ['R']     = actions.rename,
                ['@']     = actions.cd,
                ['Y']     = actions.yank_path,
                ['.']     = actions.toggle_show_hidden,
                ['D']     = actions.delete,

                ['J'] = function()
                    mark_actions.toggle_mark()
                    vim.cmd('normal! j')
                end,
                ['C'] = clipboard_actions.copy,
                ['X'] = clipboard_actions.cut,
                ['P'] = clipboard_actions.paste,
            },
            float = {
                winblend = 0,
                curdir_window = {
                    enable = false,
                    highlight_dirname = false
                },

                -- -- You can define a function that returns a table to be passed as the third
                -- -- argument of nvim_open_win().
                -- win_opts = function()
                    --   local width = math.floor(vim.o.columns * 0.8)
                    --   local height = math.floor(vim.o.lines * 0.8)
                    --   return {
                        --     border = {
                            --       "+", "─", "+", "│", "+", "─", "+", "│",
                            --     },
                            --     width = width,
                            --     height = height,
                            --     row = 1,
                            --     col = math.floor((vim.o.columns - width) / 2),
                            --   }
                            -- end,
                        },
                        hide_cursor = true,
                        on_init = function()
                            -- use visual mode
                            vim.api.nvim_buf_set_keymap(
                                0,
                                "x",
                                "J",
                                ':<C-u>lua require"lir.mark.actions".toggle_mark("v")<CR>',
                                { noremap = true, silent = true }
                            )

                            -- echo cwd
                            vim.api.nvim_echo({ { vim.fn.expand("%:p"), "Normal" } }, false, {})
                        end,
                    }

                    -- custom folder icon
                    require'nvim-web-devicons'.set_icon({
                        lir_folder_icon = {
                            icon = "",
                            color = "#7ebae4",
                            name = "LirFolderNode"
                        }
                    })
    end},
    "nvim-lua/plenary.nvim",
    'kyazdani42/nvim-web-devicons',
    {
        "ibhagwan/fzf-lua",
        -- optional for icon support
        config = function()
            -- calling `setup` is optional for customization
            require("fzf-lua").setup({
                winopts = {
                    split = "belowright new",
                    preview = {
                        hidden = "hidden"
                    }
                }
            })
        end
    },
    { "echasnovski/mini.align", config = function()
        require('mini.align').setup({})
    end} ,
    "Tetralux/odin.vim",
    "mattn/emmet-vim",
    --"cohama/lexima.vim",
    { "EdenEast/nightfox.nvim" },
    'rescript-lang/vim-rescript',
    "unblevable/quick-scope",
}


require("lazy").setup(plugins, opts)


vim.opt.path = "**"
vim.opt.swapfile = false
vim.opt.wrap = true
vim.opt.hidden = true
vim.opt.termguicolors = true
vim.opt.tabstop=4
vim.opt.softtabstop=4
vim.opt.expandtab = true
vim.opt.shiftwidth=4
vim.opt.smarttab = true
vim.opt.relativenumber = true
vim.opt.number = true
--vim.opt.cursorline = true
--vim.opt.cursorcolumn = true
vim.opt.lazyredraw = true
vim.opt.autowrite = true
vim.opt.autoread = true
vim.opt.undofile = true
vim.opt.undodir = "/tmp"
vim.opt.mouse = ""
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.clipboard = "unnamedplus"
vim.opt.scrolloff = 10


vim.g.mapleader = ' '
vim.api.nvim_set_keymap('n', '<ESC>', ':noh<CR><ESC>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', ',t', ':vs term://zsh<cr>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('x', 'p', 'P', { noremap = true })
vim.api.nvim_set_keymap('n', 'p', 'p=l', { noremap = true })
vim.api.nvim_set_keymap('n', 'G', 'Gzz', { noremap = true })
vim.api.nvim_set_keymap('n', '<C-s>', ':w<cr>', { noremap = true})
vim.api.nvim_set_keymap('', 'Q', '<NOP>', {silent = true})
vim.api.nvim_set_keymap('n', ',o', ':only<cr>:tabonly<cr>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', ',O', ':%bd!|e#|bd#<cr>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', ',l', ':e %:h<cr>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('t', '<ESC><ESC>', '<C-\\><C-n>', { noremap = true, silent = true})
vim.api.nvim_set_keymap('i', 'jk',  '<Esc>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i', 'kj',  '<Esc>', { noremap = true, silent = true })

vim.api.nvim_set_keymap('n', 'mm',  'mM', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>m',  '`M', { noremap = true, silent = true })
--vim.api.nvim_set_keymap('n', 'K',  '<NOP>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>f', "<cmd>lua require'fzf-lua'.files()<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader><leader>', "<cmd>lua require'fzf-lua'.buffers()<CR>", { noremap = true, silent = true })

vim.api.nvim_set_keymap('n', '<leader>h', "<C-w>h", { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>j', "<C-w>j", { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>k', "<C-w>k", { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>l', "<C-w>l", { noremap = true, silent = true })

vim.api.nvim_set_keymap('n', '<C-k>', ':resize -5<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<C-j>', ':resize +5<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<C-h>', ':vertical resize -5<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<C-l>', ':vertical resize +5<CR>', { noremap = true, silent = true })
vim.keymap.set('n', ',g', ':G<cr>:only<cr>', { noremap = true, silent = true })

vim.api.nvim_set_keymap('v', '<', '<gv', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', '>', '>gv', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '\'', '`', { noremap = true, silent = true })
vim.api.nvim_set_keymap('t', '<esc><esc>', '<C-\\><C-n>', { noremap = true, silent = true})
vim.keymap.set('n', 'j', 'gj', { noremap = true })
vim.keymap.set('n', 'k', 'gk', { noremap = true })

local servers = {
    go = "gopls"
}

vim.keymap.set('n', '<leader>l', function()
    local ft = vim.bo.filetype

    local server = servers[ft]

    if server ~= nil then
        if vim.lsp.is_enabled(server) then
            vim.lsp.enable(server, false)
        else
            vim.lsp.enable(server)
        end
    end

end, { noremap = true, silent = true})

vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { noremap = true, silent = true })
vim.keymap.set('n', 'gr', vim.lsp.buf.references, { noremap = true, silent = true })
-- vim.keymap.set('n', 'K', vim.lsp.buf.hover, { noremap = true, silent = true })
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { noremap = true, silent = true })
vim.diagnostic.config({ virtual_lines = true })

vim.api.nvim_create_autocmd('TermOpen', {
    group = vim.api.nvim_create_augroup('custom_terminal', { clear = true }),
    callback = function()
        vim.opt.number = false
        vim.opt.relativenumber = false
        vim.opt.cuc = false
    end
})

vim.api.nvim_create_autocmd('BufEnter', {
    group = vim.api.nvim_create_augroup('python_settings', { clear = true }),
    pattern = "*.py",
    callback = function()
        vim.opt.tabstop = 4
        vim.opt.shiftwidth = 4
    end
})

vim.keymap.set('n', '<space>st', function()
    local bufs = vim.fn.getbufinfo({ bufloaded = 1 })
    local terms = {}

    for _, buf in ipairs(bufs) do
        if vim.b[buf.bufnr].st then
            if string.sub(buf.name,1, 7) == "term://" then
                table.insert(terms, buf.bufnr)
            end
        end
    end

    local wins = vim.fn.win_findbuf(terms[1])

    if #wins > 0 then
        vim.api.nvim_win_call(wins[1], function()
            vim.cmd("normal! G")
        end)

        return
    end


    vim.cmd.split()

    if #terms >= 1 then
        -- TODO: clear terminals
        vim.api.nvim_set_current_buf(terms[1])
    else
        vim.cmd.term()
        vim.b.st = true
    end

    vim.cmd.wincmd("J")
    vim.api.nvim_win_set_height(0, 15)
end)


vim.cmd([[set errorformat+=%f(%l:%c)\ %m]])

local odin_make = vim.api.nvim_create_augroup("odin_make", {})

vim.api.nvim_create_autocmd({"BufEnter", "BufWinEnter"}, {
    pattern = "*.odin",
    group = odin_make,
    command = "setlocal makeprg=odin\\ run\\ ."
})



vim.cmd([[
    cnoreabbrev W! w!
    cnoreabbrev Q! q!
    cnoreabbrev Qall! qall!
    cnoreabbrev Wq wq
    cnoreabbrev Wa wa
    cnoreabbrev wQ wq
    cnoreabbrev WQ wq
    cnoreabbrev W w
    cnoreabbrev Q q
    cnoreabbrev Qall qall
    cnoreabbrev Wqa wqa
    cnoreabbrev E e
    cnoreabbrev Tabnew tabnew
    cnoreabbrev Vs vs
]])



vim.cmd("colorscheme carbonfox")


vim.lsp.config['gopls'] = {
    -- Command and arguments to start the server.
    cmd = { 'gopls' },

    -- Filetypes to automatically attach to.
    filetypes = { 'go' },
}

vim.api.nvim_set_hl(0, "CursorLine", { bg = "#1f5891", force = true })
vim.api.nvim_set_hl(0, "Visual", { bg = "#1f5891", force = true })
