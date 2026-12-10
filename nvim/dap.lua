-- color scheme
vim.opt.termguicolors = true
-- vim.cmd.colorscheme("habamax")

-- disable netwr
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- vim opts
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.wrap = false
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 10

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.autoindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "100"
vim.opt.showmatch = true
vim.opt.cmdheight = 1
vim.opt.completeopt = "menuone,noinsert,noselect"
vim.opt.showmode = false
vim.opt.pumheight = 10
vim.opt.pumblend = 10
vim.opt.winblend = 0
vim.opt.conceallevel = 2
vim.opt.concealcursor = ""
vim.opt.lazyredraw = true
vim.opt.synmaxcol = 300
vim.opt.fillchars = { eob = " " }

vim.opt.list = true
vim.opt.listchars = 'tab:» ,lead:•,trail:•'

local undodir = vim.fn.expand("~/.vim/undodir")
if
    vim.fn.isdirectory(undodir) == 0
then
    vim.fn.mkdir(undodir, "p")
end

vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.undofile = true
vim.opt.undodir = undodir
vim.opt.updatetime = 300
vim.opt.timeoutlen = 500
vim.opt.ttimeoutlen = 50
vim.opt.autoread = true
vim.opt.autowrite = false

vim.opt.hidden = true
vim.opt.errorbells = false
vim.opt.backspace = "indent,eol,start"
vim.opt.autochdir = false
vim.opt.iskeyword:append("-")
vim.opt.path:append("**")
vim.opt.selection = "inclusive"
vim.opt.mouse = "a"
vim.opt.clipboard:append("unnamedplus")
vim.opt.modifiable = true
vim.opt.encoding = "utf-8"
-- vim.opt.modeline = false

vim.opt.guicursor =
"n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175"

-- status line
-- Git branch function with caching and Nerd Font icon
local cached_branch = ""
local last_check = 0
local function git_branch()
    local now = vim.loop.now()
    if now - last_check > 5000 then -- Check every 5 seconds
        cached_branch = vim.fn.system("git branch --show-current 2>/dev/null | tr -d '\n'")
        last_check = now
    end
    if cached_branch ~= "" then
        return " \u{e725} " .. cached_branch .. " " -- nf-dev-git_branch
    end
    return ""
end

-- File type with Nerd Font icon
local function file_type()
    local ft = vim.bo.filetype
    local icons = {
        lua = "\u{e620} ",        -- nf-dev-lua
        python = "\u{e73c} ",     -- nf-dev-python
        javascript = "\u{e74e} ", -- nf-dev-javascript
        typescript = "\u{e628} ", -- nf-dev-typescript
        javascriptreact = "\u{e7ba} ",
        typescriptreact = "\u{e7ba} ",
        html = "\u{e736} ",     -- nf-dev-html5
        css = "\u{e749} ",      -- nf-dev-css3
        scss = "\u{e749} ",
        json = "\u{e60b} ",     -- nf-dev-json
        markdown = "\u{e73e} ", -- nf-dev-markdown
        vim = "\u{e62b} ",      -- nf-dev-vim
        sh = "\u{f489} ",       -- nf-oct-terminal
        bash = "\u{f489} ",
        zsh = "\u{f489} ",
        rust = "\u{e7a8} ",  -- nf-dev-rust
        go = "\u{e724} ",    -- nf-dev-go
        c = "\u{e61e} ",     -- nf-dev-c
        cpp = "\u{e61d} ",   -- nf-dev-cplusplus
        java = "\u{e738} ",  -- nf-dev-java
        php = "\u{e73d} ",   -- nf-dev-php
        ruby = "\u{e739} ",  -- nf-dev-ruby
        swift = "\u{e755} ", -- nf-dev-swift
        kotlin = "\u{e634} ",
        dart = "\u{e798} ",
        elixir = "\u{e62d} ",
        haskell = "\u{e777} ",
        sql = "\u{e706} ",
        yaml = "\u{f481} ",
        toml = "\u{e615} ",
        xml = "\u{f05c} ",
        dockerfile = "\u{f308} ", -- nf-linux-docker
        gitcommit = "\u{f418} ",  -- nf-oct-git_commit
        gitconfig = "\u{f1d3} ",  -- nf-fa-git
        vue = "\u{fd42} ",        -- nf-md-vuejs
        svelte = "\u{e697} ",
        astro = "\u{e628} ",
    }

    if ft == "" then
        return " \u{f15b} " -- nf-fa-file_o
    end

    return ((icons[ft] or " \u{f15b} ") .. ft)
end

-- File size with Nerd Font icon
local function file_size()
    local size = vim.fn.getfsize(vim.fn.expand("%"))
    if size < 0 then
        return ""
    end
    local size_str
    if size < 1024 then
        size_str = size .. "B"
    elseif size < 1024 * 1024 then
        size_str = string.format("%.1fK", size / 1024)
    else
        size_str = string.format("%.1fM", size / 1024 / 1024)
    end
    return " \u{f016} " .. size_str .. " " -- nf-fa-file_o
end

-- Mode indicators with Nerd Font icons
local function mode_icon()
    local mode = vim.fn.mode()
    local modes = {
        n = " \u{f121}  NORMAL",
        i = " \u{f11c}  INSERT",
        v = " \u{f0168} VISUAL",
        V = " \u{f0168} V-LINE",
        ["\22"] = " \u{f0168} V-BLOCK",
        c = " \u{f120} COMMAND",
        s = " \u{f0c5} SELECT",
        S = " \u{f0c5} S-LINE",
        ["\19"] = " \u{f0c5} S-BLOCK",
        R = " \u{f044} REPLACE",
        r = " \u{f044} REPLACE",
        ["!"] = " \u{f489} SHELL",
        t = " \u{f120} TERMINAL",
    }
    return modes[mode] or (" \u{f059} " .. mode)
end

_G.mode_icon = mode_icon
_G.git_branch = git_branch
_G.file_type = file_type
_G.file_size = file_size

vim.cmd([[
  highlight StatusLineBold gui=bold cterm=bold
]])

-- Function to change statusline based on window focus
local function setup_dynamic_statusline()
    vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
        callback = function()
            vim.opt_local.statusline = table.concat({
                "  ",
                "%#StatusLineBold#",
                "%{v:lua.mode_icon()}",
                "%#StatusLine#",
                " \u{e0b1} %f %h%m%r",  -- nf-pl-left_hard_divider
                "%{v:lua.git_branch()}",
                "\u{e0b1} ",            -- nf-pl-left_hard_divider
                "%{v:lua.file_type()}",
                "\u{e0b1} ",            -- nf-pl-left_hard_divider
                "%{v:lua.file_size()}",
                "%=",                   -- Right-align everything after this
                " \u{f017} %l:%c  %P ", -- nf-fa-clock_o for line/col
            })

            -- creating indentation for javascript exception
            if vim.bo.filetype == "javascript" then
              vim.opt.tabstop = 2
              vim.opt.shiftwidth = 2
              vim.opt.softtabstop = 2
            else
              vim.opt.tabstop = 4
              vim.opt.shiftwidth = 4
              vim.opt.softtabstop = 4
            end

        end,
    })
    vim.api.nvim_set_hl(0, "StatusLineBold", { bold = true })

    vim.api.nvim_create_autocmd({ "WinLeave", "BufLeave" }, {
        callback = function()
            vim.opt_local.statusline = "  %f %h%m%r \u{e0b1} %{v:lua.file_type()} %=  %l:%c   %P "
        end,
    })
end

setup_dynamic_statusline()

-- keymap
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

vim.keymap.set("i", "jj", "<ESC>")

vim.keymap.set("v", "<leader>c", '"+y')
vim.keymap.set("n", "<leader>fc", ":%y+<CR>")

vim.keymap.set("n", "<A-a>", "<S-_>")
vim.keymap.set("n", "<A-e>", "<S-$>")

vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>sh", ":split<CR>", { desc = "Split window horizontally" })

vim.keymap.set("n", "<leader>t", ":bot term<CR>", { desc = "Open terminal in the window" })

vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })

vim.keymap.set("n", "<leader>k", ":bd<CR>", { desc = "kill buffer" })

vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.highlight.on_yank()
    end,
})

-- auto cmds
local augroup = vim.api.nvim_create_augroup("UserConfig", { clear = true })

-- Format on save (ONLY real file buffers, ONLY when efm is attached)
vim.api.nvim_create_autocmd("BufWritePre", {
    group = augroup,
    pattern = {
        "*.lua",
        "*.py",
        "*.go",
        "*.json",
        "*.sh",
        "*.bash",
        "*.zsh",
        "*.c",
        "*.cpp",
        "*.h",
        "*.hpp",
        "*.hs",
        "*.zig",
        "*.rs",
        "*.java",
        "*.odin",
        "*.js"
    },
    callback = function(args)
        -- avoid formatting non-file buffers (helps prevent weird write prompts)
        if vim.bo[args.buf].buftype ~= "" then
            return
        end

        if not vim.bo[args.buf].modifiable then
            return
        end

        if vim.api.nvim_buf_get_name(args.buf) == "" then
            return
        end

        local has_efm = false
        for _, c in ipairs(vim.lsp.get_clients({ bufnr = args.buf })) do
            if c.name == "efm" then
                has_efm = true
                break
            end
        end
        if not has_efm then
            return
        end

        pcall(vim.lsp.buf.format, {
            bufnr = args.buf,
            timeout_ms = 2000,
            filter = function(c)
                return c.name == "efm"
            end,
        })
    end,
})

-- return to last cursor position
vim.api.nvim_create_autocmd("BufReadPost", {
    group = augroup,
    desc = "Restore last cursor position",
    callback = function()
        if vim.o.diff then -- except in diff mode
            return
        end

        local last_pos = vim.api.nvim_buf_get_mark(0, '"') -- {line, col}
        local last_line = vim.api.nvim_buf_line_count(0)

        local row = last_pos[1]
        if row < 1 or row > last_line then
            return
        end

        pcall(vim.api.nvim_win_set_cursor, 0, last_pos)
    end,
})

-- wrap, linebreak and spellcheck on markdown and text files
vim.api.nvim_create_autocmd("FileType", {
    group = augroup,
    pattern = { "markdown", "text", "gitcommit" },
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        vim.opt_local.spell = true
    end,
})

-- plugins
vim.pack.add({
    "https://www.github.com/lewis6991/gitsigns.nvim",
    "https://www.github.com/echasnovski/mini.nvim",
    "https://www.github.com/ibhagwan/fzf-lua",
    -- Language Server Protocols
    "https://www.github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/creativenull/efmls-configs-nvim",
    {
        src = "https://github.com/saghen/blink.cmp",
        version = vim.version.range("1.*"),
    },
    "https://github.com/L3MON4D3/LuaSnip",
    "https://github.com/MunifTanjim/nui.nvim",
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/MunifTanjim/nui.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/nvim-tree/nvim-tree.lua",
    -- dap
    "https://github.com/mfussenegger/nvim-dap",
    "https://github.com/rcarriga/nvim-dap-ui",
    "https://github.com/nvim-neotest/nvim-nio",
    -- theme
    "https://github.com/ellisonleao/gruvbox.nvim",
})

require("fzf-lua").setup({})

--vim.keymap.set("n", "<leader>ff", function()
--    require("fzf-lua").files()
--end, { desc = "FZF Files" })
--vim.keymap.set("n", "<leader>fs", function()
--    require("fzf-lua").live_grep()
--end, { desc = "FZF Live Grep" })
--vim.keymap.set("n", "<leader>fb", function()
--    require("fzf-lua").buffers()
--end, { desc = "FZF Buffers" })

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fs', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

local dap = require('dap')
vim.keymap.set('n', '<leader>db', dap.toggle_breakpoint, { desc = 'toggle breakpoint' })
vim.keymap.set('n', '<leader>dr', dap.continue, { desc = 'run debug' })
vim.keymap.set('n', '<leader>dc', dap.step_over, { desc = 'step over' })
vim.keymap.set('n', '<leader>dq', dap.terminate, { desc = 'terminate' })

local dapui = require('dapui')
dapui.setup()

-- define gdb adapter
dap.adapters.gdb = {
    type = "executable",
    command = "gdb",
    args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
}

-- define codelldb adapter (server-based)
dap.adapters.lldb = {
    type = "server",
    port = "${port}",
    executable = {
        command = "codelldb", -- mason adds this binary to PATH
        args = { "--port", "${port}" },
    },
}

-- configure c/cpp debug with gdb
local gdb_config = {
    {
        name = "launch file (GDB)",
        type = "gdb", 
        request = "launch",
        program = function()
            local path = vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
            -- force conversion to full absolute path (e.g. /home/user/project/main)
            return vim.fn.fnamemodify(path, ":p")
        end,
        cwd = '${workspaceFolder}',
        stopAtBeginningOfMainSubprogram = false,
        sourceFileMap = {
            ["${workdspaceFolder}"] = "${workspaceFolder}"
        },
    },
}

-- configure c/cpp debug with lldb
local lldb_config = {
    {
        name = "launch file (LLDB)",
        type = "lldb",
        request = "launch",
        program = function()
            return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
        end,
        cwd = "${workspaceFolder}",
        stopOnEntry = false,
        args = {},
    },
}

dap.configurations.c = lldb_config
dap.configurations.cpp = lldb_config

-- automatically open/close DAP UI when starting/ending a debugging session
dap.listeners.before.attach.dapui_config = function()
    dapui.open()
end

dap.listeners.before.launch.dapui_config = function()
    dapui.open()
end

dap.listeners.before.event_terminated.dapui_config = function()
    dapui.close()
end

dap.listeners.before.event_exited.dapui_config = function()
    dapui.close()
end

require("mini.ai").setup({})
require("mini.comment").setup({})
require("mini.move").setup({})
require("mini.surround").setup({})
require("mini.cursorword").setup({})
require("mini.indentscope").setup({})
require("mini.pairs").setup({})
require("mini.trailspace").setup({})
require("mini.bufremove").setup({})
require("mini.notify").setup({})
require("mini.icons").setup({})

require("gitsigns").setup({
    signs = {
        add = { text = "\u{2590}" },          -- ▏
        change = { text = "\u{2590}" },       -- ▐
        delete = { text = "\u{2590}" },       -- ◦
        topdelete = { text = "\u{25e6}" },    -- ◦
        changedelete = { text = "\u{25cf}" }, -- ●
        untracked = { text = "\u{25cb}" },    -- ○
    },
    signcolumn = true,
    current_line_blame = false,
})

require("mason").setup({})

-- lsp

local diagnostic_signs = {
    Error = " ",
    Warn = " ",
    Hint = "",
    Info = "",
}

vim.diagnostic.config({
    virtual_text = { prefix = "●", spacing = 4 },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = diagnostic_signs.Error,
            [vim.diagnostic.severity.WARN] = diagnostic_signs.Warn,
            [vim.diagnostic.severity.INFO] = diagnostic_signs.Info,
            [vim.diagnostic.severity.HINT] = diagnostic_signs.Hint,
        },
    },
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    float = {
        border = "rounded",
        source = true,
        header = "",
        prefix = "",
        focusable = false,
        style = "minimal",
    },
})

do
    local orig = vim.lsp.util.open_floating_preview
    function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
        opts = opts or {}
        opts.border = opts.border or "rounded"
        return orig(contents, syntax, opts, ...)
    end
end

local function lsp_on_attach(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if not client then
        return
    end

    local bufnr = ev.buf
    local opts = { noremap = true, silent = true, buffer = bufnr }

    vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', opts)
    vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
    vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
    vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
    vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
    vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
    vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
    vim.keymap.set('v', '<leader>rw', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
    -- vim.keymap.set({ 'n', 'x' }, '<F3>', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts)
    -- vim.keymap.set('n', '<F4>', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)

    if client:supports_method("textDocument/codeAction", bufnr) then
        vim.keymap.set("n", "<leader>oi", function()
            vim.lsp.buf.code_action({
                context = { only = { "source.organizeImports" }, diagnostics = {} },
                apply = true,
                bufnr = bufnr,
            })
            vim.defer_fn(function()
                vim.lsp.buf.format({ bufnr = bufnr })
            end, 50)
        end, opts)
    end

    vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = bufnr,
        callback = function()
            vim.lsp.buf.format()
            -- convert tabs into spaces after formating
            vim.cmd "retab"
        end,
    })
end

vim.api.nvim_create_autocmd("LspAttach", { group = augroup, callback = lsp_on_attach })

require("blink.cmp").setup({
    keymap = {
        preset = "none",
        ["<Tab>"] = { "accept", "fallback" },
        -- ["<Tab>"] = { "show", "hide" },
        ["<CR>"] = { "accept", "fallback" },
        ["<C-j>"] = { "select_next", "fallback" },
        ["<C-k>"] = { "select_prev", "fallback" },
        -- ["<Tab>"] = { "snippet_forward", "fallback" },
        -- ["<S-Tab>"] = { "snippet_backward", "fallback" },
    },
    appearance = { nerd_font_variant = "mono" },
    completion = { menu = { auto_show = true } },
    sources = { default = { "lsp", "path", "buffer", "snippets" } },
    snippets = {
        expand = function(snippet)
            require("luasnip").lsp_expand(snippet)
        end,
    },

    fuzzy = {
        implementation = "prefer_rust",
        prebuilt_binaries = { download = true },
    },
})

vim.lsp.config["*"] = {
    capabilities = require("blink.cmp").get_lsp_capabilities(),
}

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = { globals = { "vim" } },
            telemetry = { enable = false },
        },
    },
})

vim.lsp.config("ts_ls", { })
vim.lsp.config("ols", {})
vim.lsp.config("pyright", {})
vim.lsp.config("bashls", {})
vim.lsp.config("gopls", {})
vim.lsp.config("clangd", {})
vim.lsp.config("jdtls", {
    settings = {
        java = {
            eclipse = { downloadSources = true, },
            maven = { downloadSources = true, },
            implementationsCodeLens = { enabled = true, },
            referencesCodeLens = { enabled = true, },
            references = { enabled = true, },
            signatureHelp = { enabled = true },
            format = {
                enabled = true,
                comments = { enabled = false },
                tabSize = 4,
            },
        },
        sources = {
            organizeImports = {
                starThreshold = 9999,
                staticStarThreshold = 9999,
            },
        },
    }
})

do
    local luacheck = require("efmls-configs.linters.luacheck")
    local stylua = require("efmls-configs.formatters.stylua")

    local flake8 = require("efmls-configs.linters.flake8")
    local black = require("efmls-configs.formatters.black")

    local prettier_d = require("efmls-configs.formatters.prettier_d")
    local eslint_d = require("efmls-configs.linters.eslint_d")

    local fixjson = require("efmls-configs.formatters.fixjson")

    local shellcheck = require("efmls-configs.linters.shellcheck")
    local shfmt = require("efmls-configs.formatters.shfmt")

    local cpplint = require("efmls-configs.linters.cpplint")
    local clangfmt = require("efmls-configs.formatters.clang_format")

    local go_revive = require("efmls-configs.linters.go_revive")
    local gofumpt = require("efmls-configs.formatters.gofumpt")

    vim.lsp.config("efm", {
        filetypes = {
            "c",
            "cpp",
            "go",
            "json",
            "jsonc",
            "lua",
            "markdown",
            "python",
            "sh",
            "odin",
            "javascript",
            "typescript"
        },
        init_options = { documentFormatting = true },
        settings = {
            languages = {
                c = { clangfmt, cpplint },
                go = { gofumpt, go_revive },
                cpp = { clangfmt, cpplint },
                json = { eslint_d, fixjson },
                jsonc = { eslint_d, fixjson },
                lua = { luacheck, stylua },
                markdown = { prettier_d },
                python = { flake8, black },
                sh = { shellcheck, shfmt },
            },
        },
    })
end

vim.lsp.enable({
    "lua_ls",
    "pyright",
    "bashls",
    "gopls",
    "clangd",
    "rust_analyzer",
    "zls",
    "efm",
    "hls",
    "jdtls",
    "ols",
    "ts_ls"
})

require('telescope').setup({})

local nvim_tree_config = {
    sort = {
      sorter = "case_sensitive",
    },
    view = {
      width = 40,
    },
    renderer = {
      group_empty = true,
    },
    filters = {
      dotfiles = false,
    },
  }

require("nvim-tree").setup(nvim_tree_config)

vim.o.background = "dark" -- or "light" for light mode
vim.cmd.colorscheme("gruvbox")
