-- Marco Cetica's nVim setup
-- Last edit: Dec 2026
--

--
-- General settings
--
vim.opt.showmatch = true
vim.opt.ruler = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.mouse = "a"
vim.opt.number = true
vim.opt.termguicolors = true

--
-- Shortcuts
--
vim.keymap.set("n", "<Esc><Esc>", "<cmd>nohlsearch<CR>", { silent = true, desc = "Clear search highlighting" })
vim.keymap.set("n", "<leader>tn", "<cmd>tabnew<CR>", { silent = true, desc = "New tab" })
vim.keymap.set("n", "<leader>tc", "<cmd>tabclose<CR>", { silent = true, desc = "Close tab" })
vim.keymap.set("n", "<leader>tl", "<cmd>tabnext<CR>", { silent = true, desc = "Next tab" })
vim.keymap.set("n", "<leader>th", "<cmd>tabprevious<CR>", { silent = true, desc = "Previous tab" })
vim.keymap.set("n", "<leader>tL", "<cmd>silent! tabmove +1<CR>", { silent = true, desc = "Move tab to the right" })
vim.keymap.set("n", "<leader>tH", "<cmd>silent! tabmove -1<CR>", { silent = true, desc = "Move tab to the left" })

--
-- Plugins
--
local Plug = vim.fn["plug#"]
vim.call("plug#begin")

-- Themes
Plug("projekt0n/github-nvim-theme")
Plug("nvim-lualine/lualine.nvim")
Plug("nvim-tree/nvim-web-devicons")

-- Completion
Plug("hrsh7th/nvim-cmp")
Plug("hrsh7th/cmp-nvim-lsp")
Plug("hrsh7th/cmp-buffer")
Plug("hrsh7th/cmp-path")

-- Search
Plug("nvim-lua/plenary.nvim")
Plug("nvim-telescope/telescope.nvim")

-- Git
Plug("lewis6991/gitsigns.nvim")

-- Zen mode
Plug("folke/zen-mode.nvim")

-- Markdown
vim.g.table_mode_corner = "|"
Plug("dhruvasagar/vim-table-mode")
Plug("MeanderingProgrammer/render-markdown.nvim")

-- File tree 
Plug("preservim/nerdtree")
Plug("ryanoasis/vim-devicons") -- this must be loaded last

vim.call("plug#end")

--
-- Themes
--
vim.cmd.colorscheme("github_dark_default")
vim.api.nvim_set_hl(0, "TabLineSel", { fg = "#ffffff", bg = "#0d419d", bold = true })
vim.api.nvim_set_hl(0, "TabLine", { fg = "#efdcdc", bg = "#4d4d4d" })

require("lualine").setup({
  options = {
    theme = "auto",
    icons_enabled = true,
    section_separators = { left = "\u{e0b0}", right = "\u{e0b2}" },
    component_separators = { left = "\u{e0b1}", right = "\u{e0b3}" },
  },
  extensions = { "nerdtree" },
})

--
-- NERDTree
--
vim.keymap.set("n", "<leader>b", "<cmd>NERDTreeToggle<CR>", { silent = true, desc = "Toggle NERDTree" })

--
-- Git signs
--
require("gitsigns").setup()
vim.keymap.set("n", "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>", { silent = true, desc = "Preview git change" })
vim.keymap.set("n", "<leader>gd", "<cmd>Gitsigns diffthis<CR>", { silent = true, desc = "Diff current file" })

--
-- Diff of two files
--
vim.api.nvim_create_user_command("Diff", function(opts)
  if #opts.fargs ~= 2 then
    vim.notify("Usage: :Diff <FIRST_FILE> <SECOND_FILE>", vim.log.levels.ERROR)
    return
  end
  local first, second = vim.fs.normalize(opts.fargs[1]), vim.fs.normalize(opts.fargs[2])
  local result = vim.system({ "diff", "-u", "--", first, second }, { text = true }):wait()
  if result.code > 1 then
    vim.notify(vim.trim(result.stderr), vim.log.levels.ERROR)
    return
  elseif result.code == 0 then
    vim.notify("The files are identical")
    return
  end

  -- Use the current buffer if it's empty or a :vsplit otherwise
  local empty = vim.api.nvim_buf_get_name(0) == "" and not vim.bo.modified and vim.bo.buftype == ""
  vim.cmd(empty and "enew" or "vnew")
  local lines = vim.split(result.stdout, "\n")
  table.remove(lines) -- empty string after the last newline
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.bo.buftype = "nofile"
  vim.bo.bufhidden = "wipe"
  vim.bo.swapfile = false
  vim.bo.filetype = "diff"
end, { nargs = "+", complete = "file", desc = "Show the diff of two files" })
vim.keymap.set("n", "<leader>d", ":Diff ", { desc = "Diff two files" })

--
-- Zen Mode
--
local zen = require("zen-mode")
zen.setup({
  window = {
    width = 100,
    options = { number = false, signcolumn = "no" },
  },
})
vim.keymap.set("n", "<leader>z", zen.toggle, { desc = "Toggle Zen mode" })

--
-- Project search
--
local telescope = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", telescope.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", telescope.live_grep, { desc = "Search text in project" })
vim.keymap.set("n", "<leader>fw", telescope.grep_string, { desc = "Search word under cursor" })
vim.keymap.set("n", "<leader>fb", telescope.buffers, { desc = "Find buffers" })

--
-- Completion
--
local cmp = require("cmp")
cmp.setup({
  snippet = {
    expand = function(args)
      vim.snippet.expand(args.body)
    end,
  },
  window = {
    completion = cmp.config.window.bordered(),
    documentation = cmp.config.window.bordered(),
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<C-e>"] = cmp.mapping.abort(),
    ["<C-d>"] = cmp.mapping.scroll_docs(4),
    ["<C-u>"] = cmp.mapping.scroll_docs(-4),
    ["<CR>"] = cmp.mapping.confirm({ select = false }),
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif vim.snippet.active({ direction = 1 }) then
        vim.snippet.jump(1)
      else
        fallback()
      end
    end, { "i", "s" }),
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif vim.snippet.active({ direction = -1 }) then
        vim.snippet.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "path" },
  }, {
    { name = "buffer" },
  }),
})

--
-- LSP
--
vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

vim.lsp.config("pyright", {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = {
    "pyrightconfig.json",
    "pyproject.toml",
    "setup.py",
    "setup.cfg",
    "requirements.txt",
    ".git",
  },
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "openFilesOnly",
      },
    },
  },
})

vim.lsp.config("clangd", {
  cmd = { "clangd", "--background-index" },
  filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
  root_markers = {
    ".clangd",
    "compile_commands.json",
    "compile_flags.txt",
    ".git",
  },
})

vim.lsp.enable({ "pyright", "clangd" })

vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  float = { border = "rounded" },
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLsp", { clear = true }),
  callback = function(ev)
    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
    end
    map("gd", vim.lsp.buf.definition, "Go to definition")
    map("gD", vim.lsp.buf.declaration, "Go to declaration")
    map("<leader>e", vim.diagnostic.open_float, "Show line diagnostics")
  end,
})
