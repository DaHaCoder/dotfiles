-- ============================================================
-- PLUGINS
-- ============================================================

vim.cmd([[
    call plug#begin('~/.local/share/nvim/plugins')

    " ALL PLUGINS
    " ===========

    Plug 'neoclide/coc.nvim', {'branch': 'release'}
    Plug 'neoclide/coc-vimtex'
    " Plug 'glacambre/firenvim', { 'do': { _ -> firenvim#install(0) } }
    " Plug 'glepnir/dashboard-nvim'
    Plug 'Yggdroot/indentLine'
    " Plug 'lukas-reineke/indent-blankline.nvim'
    " Plug 'frabjous/knap'
    Plug 'iamcco/markdown-preview.nvim', { 'do': { -> mkdp#util#install() }, 'for': ['markdown', 'vim-plug']}
    Plug 'preservim/nerdtree'
    Plug 'NvChad/nvim-colorizer.lua'
    " Plug 'emakman/nvim-latex-previewer'
    Plug 'jbyuki/nabla.nvim'
    Plug 'nvim-treesitter/nvim-treesitter', { 'branch': 'master', 'do': ':TSUpdate' }
    " Plug 'nvim-lua/plenary.nvim'
    Plug 'sphamba/smear-cursor.nvim'
    Plug 'folke/snacks.nvim'
    Plug 'preservim/tagbar'
    " Plug 'nvim-telescope/telescope.nvim', { 'tag': '0.1.2' }
    Plug 'vim-airline/vim-airline'
    Plug 'vim-airline/vim-airline-themes'
    Plug 'tpope/vim-commentary'
    " Plug 'ap/vim-css-color'
    Plug 'ryanoasis/vim-devicons'
    Plug 'xuhdev/vim-latex-live-preview', { 'for': 'tex' }
    Plug 'lervag/vimtex'
    Plug 'mg979/vim-visual-multi', {'branch': 'master'}
    Plug 'mipmip/vim-scimark'
    Plug 'honza/vim-snippets'
    Plug 'SirVer/ultisnips'

    " color schemes
    " -------------
    Plug 'haishanh/night-owl.vim'
    Plug 'pineapplegiant/spaceduck'
    Plug 'taDachs/kit.vim'
    " Plug 'dracula/vim'
    Plug 'DaHaCoder/helix.vim'
    Plug 'DaHaCoder/dracula-helix-vim'

    call plug#end()
]])


-- ============================================================
-- BASIC SETTINGS
-- ============================================================

-- basic settings
-- --------------
vim.cmd("syntax on")
vim.cmd("filetype plugin indent on")

-- Neovim uses UTF-8 natively.
-- No need for 'set encoding=utf-8'.

vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.tabstop = 4

vim.opt.termguicolors = true
vim.opt.background = "dark"
vim.opt.updatetime = 400
-- --------------


-- numbering
-- ---------
vim.opt.number = true
vim.opt.relativenumber = true

local numbertoggle = vim.api.nvim_create_augroup(
    "numbertoggle",
    { clear = true }
)

vim.api.nvim_create_autocmd(
    { "BufEnter", "FocusGained", "InsertLeave" },
    {
        group = numbertoggle,
        pattern = "*",
        command = "set relativenumber"
    }
)

vim.api.nvim_create_autocmd(
    { "BufLeave", "FocusLost", "InsertEnter" },
    {
        group = numbertoggle,
        pattern = "*",
        command = "set norelativenumber"
    }
)
-- ---------


-- delete trailing whitespace
-- --------------------------
local function delete_trailing_whitespace()
    local view = vim.fn.winsaveview()

    vim.cmd([[%s/\s\+$//e]])

    vim.fn.winrestview(view)
end

vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*",
    callback = delete_trailing_whitespace
})

-- --------------------------


-- cursorline
-- ----------
vim.opt.cursorline = true

-- vim.opt.cursorcolumn = true
-- ============================================================
-- CURSOR ANIMATION & BLINKING
-- ============================================================

-- 1. Hüpf- & Schweif-Effekt aktivieren
require("smear_cursor").setup({
    -- Passt die Farbe des Schweifs automatisch an den Text an (alternativ z. B. "#bd93f9" für Dracula-Lila)
    cursor_color = "#00FF7F",
    -- Verhindert das Aufblitzen des echten Cursors am Zielort während des Flugs
    hide_target_hack = true,
})

-- 2. Blinken aktivieren (Block im Normal-Modus, dünner Strich beim Tippen)
vim.opt.guicursor = "n-v-c-sm:block-blinkwait700-blinkon400-blinkoff250,i-ci-ve:ver25-blinkwait700-blinkon400-blinkoff250"
-- ----------


-- splitting
-- ---------
vim.opt.splitbelow = true
vim.opt.splitright = true
-- ---------


-- indentline
-- ----------
vim.g.indentLine_char = "┊"
vim.g.indentLine_leadingSpaceEnabled = 1
vim.g.indentLine_leadingSpaceChar = "·"
vim.g.indentLine_color_gui = "#5A7296"

vim.g.markdown_syntax_conceal = 0
vim.g.tex_conceal = ""
vim.g.vim_json_conceal = 0
-- ----------


-- ============================================================
-- COLORS AND THEMES
-- ============================================================
vim.cmd.colorscheme("dracula")


-- ============================================================
-- AIRLINE
-- ============================================================
vim.g.airline_theme = "dracula"

vim.g["airline#extensions#tabline#enabled"] = 1
vim.g["airline#extensions#tabline#formatter"] = "unique_tail"

vim.g.airline_powerline_fonts = 1

vim.g.airline_symbols = {
    branch = "",
    readonly = "",
    linenr = "",
    paste = "∥",
    whitespace = "Ξ"
}

vim.g.airline_left_sep = ""
vim.g.airline_left_alt_sep = ""
vim.g.airline_right_sep = ""
vim.g.airline_right_alt_sep = ""


-- ============================================================
-- COC
-- ============================================================
-- coc.nvim works best on Vim >= 8.2.0750 and Neovim >= 0.5.0.
-- You can disable the startup warning with this setting.
vim.g.coc_disable_startup_warning = 1

vim.g.coc_global_extensions = {
    "coc-texlab", -- LaTeX
    "coc-pyright", -- Python
    "coc-lua", -- Lua
    "coc-json", -- JSON
    "coc-sh", -- Bash / Shell
    "coc-html", -- HTML
    "coc-css", -- CSS
    "coc-markdownlint", -- Markdown
    "coc-tsserver" -- JavaScript, TypeScript
}

-- autocompletion with ENTER + TAB
-- --------------------------------
-- Keep the original Coc mappings to preserve their exact behavior.
vim.cmd([[
    function! s:check_back_space() abort
        let col = col('.') - 1
        return !col || getline('.')[col - 1] =~# '\s'
    endfunction

    let g:coc_snippet_next = '<tab>'

    inoremap <silent><expr> <CR>
        \ coc#pum#visible() ? coc#pum#confirm() :
        \ "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

    inoremap <silent><expr> <C-x><C-z>
        \ coc#pum#visible() ? coc#pum#stop() :
        \ "\<C-x>\<C-z>"

    inoremap <silent><expr> <TAB>
        \ coc#pum#visible() ? coc#pum#next(1) :
        \ <SID>check_back_space() ? "\<Tab>" :
        \ coc#refresh()

    inoremap <expr><S-TAB>
        \ coc#pum#visible() ? coc#pum#prev(1) :
        \ "\<C-h>"

    inoremap <silent><expr> <c-space> coc#refresh()
]])
-- --------------------------------


-- ============================================================
-- MARKDOWN-PREVIEW
-- ============================================================
vim.g.mkdp_auto_start = 1
vim.g.mkdp_auto_close = 1
vim.g.mkdp_refresh_slow = 0
vim.g.mkdp_command_for_global = 0
vim.g.mkdp_open_to_the_world = 0

vim.g.mkdp_open_ip = ""
vim.g.mkdp_browser = ""
vim.g.mkdp_echo_preview_url = 0
vim.g.mkdp_browserfunc = ""

vim.g.mkdp_preview_options = {
    mkit = {},
    katex = {},
    uml = {},
    maid = {},
    disable_sync_scroll = 0,
    sync_scroll_type = "middle",
    hide_yaml_meta = 1,
    sequence_diagrams = {},
    flowchart_diagrams = {},
    content_editable = false,
    disable_filename = 0,
    toc = {}
}

vim.g.mkdp_markdown_css = ""
vim.g.mkdp_highlight_css = ""

vim.g.mkdp_port = ""
vim.g.mkdp_page_title = "「${name}」"
vim.g.mkdp_filetypes = { "markdown" }
vim.g.mkdp_theme = "dark"


-- ============================================================
-- NVIM-COLORIZER
-- ============================================================
require("colorizer").setup()


-- ============================================================
-- VIM-LATEX-LIVE-PREVIEW
-- ============================================================

-- vim.g.livepreview_previewer = "okular"
-- vim.g.livepreview_engine = "pdflatex"
-- vim.g.livepreview_use_biber = 1
-- vim.g.livepreview_cursorhold_recompile = 0


-- ============================================================
-- VIMTEX
-- ============================================================
vim.g.vimtex_view_method = "zathura"
vim.g.vimtex_view_general_viewer = "zathura"

vim.g.vimtex_view_general_options =
    "--unique file:@pdf\\#src:@line@tex"

vim.g.vimtex_quickfix_open_on_warning = 0

vim.g.vimtex_version_check = 0

vim.g.vimtex_compiler_latexmk_engines = {
    ["_"] = "-lualatex"
}

vim.g.vimtex_compiler_method = "latexmk"
vim.g.vimtex_compiler_latexmk = {
    aux_dir = ".aux", -- Hier eintragen statt in options!
    out_dir = "",
    callback = 1,
    continuous = 1,
    executable = "latexmk",
    hooks = {},
    options = {
        "-verbose",
        "-file-line-error",
        "-interaction=nonstopmode",
        "-synctex=1"
    }
}

-- VimTeX cleanup

vim.api.nvim_create_augroup("vimtex_cleanup", {
    clear = true
})

vim.api.nvim_create_autocmd("User", {
    group = "vimtex_cleanup",
    pattern = "VimtexEventQuit",
    command = "VimtexClean"
})

-- ============================================================
-- NABLA
-- ============================================================
package.loaded["nvim-treesitter.parsers"] = { has_parser = function() return true end }

vim.keymap.set("n", "<leader>p", function()
    require("nabla").popup({ border = "rounded" })
end, { desc = "LaTeX Formel-Vorschau" })

-- ============================================================
-- SNACKS
-- ============================================================
require("snacks").setup({
    image = {
        enabled = true,
        doc = {
            enabled = true,
            inline = false, -- Lässt deinen reinen LaTeX-Code im Buffer komplett unberührt
            float = true,   -- Öffnet das schwebende Vorschaufenster, wenn der Cursor auf einer Formel steht
        },
        math = {
            enabled = true,
            latex = {
                font_size = "Large",
                packages = { "amsmath", "amssymb", "amsfonts", "amscd", "mathtools", "physics" },
            },
        },
    },
})
-- Schriftfarbe der gerenderten Formel (Weiß)
vim.api.nvim_set_hl(0, "SnacksImageMath", { fg = "#FFFFFF" })

-- Hintergrundfarbe (und optional Rahmenfarbe) des schwebenden Vorschaufensters
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#131A24" })
vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#00FF7F", bg = "#131A24" })

-- Verknüpft den Dateityp "tex" mit dem kompilierten "latex"-Parser (ohne den kaputten Highlighter zu starten)
vim.treesitter.language.register("latex", { "tex", "plaintex" })

-- Schwebende Vorschau manuell per <leader>v öffnen
vim.keymap.set("n", "<leader>v", function()
    Snacks.image.hover()
end, { desc = "LaTeX Grafik-Vorschau (Snacks)" })

-- ============================================================
-- ULTISNIPS
-- ============================================================
vim.g.UltiSnipsExpandTrigger = "<Tab>"
vim.g.UltiSnipsJumpForwardTrigger = "<Tab>"
vim.g.UltiSnipsJumpBackwardTrigger = "<S-Tab>"

vim.g.UltiSnipsSnippetDirectories = {
    vim.fn.expand("~/.config/nvim/UltiSnips")
}


-- ============================================================
-- PYTHON
-- ============================================================
vim.g.python3_host_prog =
    vim.fn.expand("~/.venvs/neovim/bin/python")
