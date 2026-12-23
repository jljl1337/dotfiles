-- nvim general keymaps
-- Insert mode: jk -> Escape
vim.keymap.set("i", "jk", "<Esc>")

-- Visual mode: indent and keep selection
vim.keymap.set("v", ">", ">gv")
vim.keymap.set("v", "<", "<gv")

-- Normal mode: indent
vim.keymap.set("n", "<", "<<")
vim.keymap.set("n", ">", ">>")

-- Remove highlight after search in file
vim.keymap.set('n', '<leader><esc>', '<cmd>nohlsearch<CR>')

-- Navigate splits seamlessly using Ctrl + h/j/k/l
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to left split' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to bottom split' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to top split' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to right split' })

-- Toggle comment
vim.keymap.set('n', '<leader>/', 'gcc', { remap = true, desc = 'Toggle comment (line)' })
vim.keymap.set('v', '<leader>/', 'gc', { remap = true, desc = 'Toggle comment (selection)' })

-- Using <leader> + 1..9 to navigate
local tree_filetypes = {
    NvimTree = true,
    ['neo-tree'] = true,
    ['neo-tree-popup'] = true,
    minifiles = true,
    -- oil = true,
}

local function is_tree_win(win)
    local buf = vim.api.nvim_win_get_buf(win)
    local ft = vim.bo[buf].filetype
    local name = vim.api.nvim_buf_get_name(buf)

    return tree_filetypes[ft]
        or name:match('NvimTree_') -- nvim-tree buffer name
        or name:match('neo%-tree')
end

local function focus_window(n)
    local candidates = {}

    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        local cfg = vim.api.nvim_win_get_config(win)
        local is_floating = cfg.relative ~= ''

        if not is_floating and not is_tree_win(win) then
            table.insert(candidates, win)
        end
    end

    -- sort by position (top-to-bottom, then left-to-right)
    table.sort(candidates, function(a, b)
        local pa = vim.api.nvim_win_get_position(a)
        local pb = vim.api.nvim_win_get_position(b)
        if pa[1] == pb[1] then
            return pa[2] < pb[2]
        end
        return pa[1] < pb[1]
    end)

    if candidates[n] then
        vim.api.nvim_set_current_win(candidates[n])
    end
end

for i = 1, 9 do
    vim.keymap.set('n', '<leader>' .. i, function() focus_window(i) end,
        { desc = 'Focus window ' .. i })
end

-- Save
vim.keymap.set("n", "<C-s>", ":w<CR>")
vim.keymap.set("n", "<leader>S", ":w ++p<CR>")
vim.keymap.set("n", "<leader>s", ":wa ++p<CR>")

-- Quit
vim.keymap.set("n", "<C-q>", ":q<CR>")
vim.keymap.set("n", "<S-q>", ":q!<CR>")
vim.keymap.set("n", "<leader>q", ":qa<CR>")
vim.keymap.set("n", "<leader>Q", ":qa!<CR>")

-- Change without copying the text
vim.keymap.set({ "n", "x" }, "c", '"_c')
vim.keymap.set({ "n", "x" }, "C", '"_C')

-- Simulate Alt + up/down arrow with J/K in visual line mode
vim.keymap.set('x', 'J', ":m '>+1<CR>gv=gv", { silent = true })
vim.keymap.set('x', 'K', ":m '<-2<CR>gv=gv", { silent = true })

-- Plugins keymaps

-- The keymaps of the following plugins are configured in their corresponding
-- file:
--
-- nvim-cmp (auto complete)
-- copilot (AI code completion)

-- nvim-tree
-- keymaps when tree is focus are managed in the plugin file as it open other
-- files after pressing l when editing file
vim.keymap.set('n', '<leader>e', function()
    local api = require('nvim-tree.api')
    local view = require('nvim-tree.view')

    -- If nvim-tree thinks it's open but the window isn't actually valid,
    -- its state is desynced (e.g. from session restore) — force a fresh open.
    if view.is_visible() and api.tree.is_tree_buf() then
        api.tree.close()
    else
        api.tree.open() -- open() re-initializes more reliably than focus()
    end
end, { desc = 'Toggle/Focus nvim-tree' })
vim.keymap.set('n', '<leader>ft', ':NvimTreeFindFile<CR>', { silent = true })

-- Lazy
vim.keymap.set("n", "<leader>l", "<cmd>Lazy<cr>", { desc = "Open Lazy" })

-- telescope
vim.keymap.set('n', '<leader>ff', ':Telescope find_files<cr>', { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fF', ':Telescope find_files no_ignore=true<cr>',
    { desc = 'Telescope find files (including gitignored files)' })
vim.keymap.set('n', '<leader>fg', ':Telescope live_grep<cr>', { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fG', function()
    require("telescope.builtin").live_grep({
        additional_args = function()
            return { "--no-ignore", "--hidden" }
        end,
    })
end, { desc = 'Telescope live grep (including gitignored files)' })
vim.keymap.set('n', '<leader>fd', ':Telescope diagnostics<cr>', { desc = 'Telescope diagnostics' })
vim.keymap.set('n', 'gd', ':Telescope lsp_definitions<cr>', { desc = 'Telescope LSP definitions' })
vim.keymap.set('n', 'gf', ':Telescope lsp_references<cr>', { desc = 'Telescope LSP references' })
vim.keymap.set('n', 'gi', ':Telescope lsp_implementations<cr>', { desc = 'Telescope LSP implementations' })
vim.keymap.set('n', 'gt', ':Telescope lsp_type_definitions<cr>', { desc = 'Telescope LSP type definitions' })

-- Lspsaga
vim.keymap.set('n', '[d', "<cmd>Lspsaga diagnostic_jump_prev<CR>")
vim.keymap.set('n', ']d', "<cmd>Lspsaga diagnostic_jump_next<CR>")
vim.keymap.set("n", "<leader>d", "<cmd>Lspsaga show_line_diagnostics<CR>")
vim.keymap.set("n", "<leader>a", "<cmd>Lspsaga code_action<CR>")
vim.keymap.set("n", "K", "<cmd>Lspsaga hover_doc<CR>")
vim.keymap.set("n", "<leader>rn", "<cmd>Lspsaga rename<CR>")

-- ToggleTerm
vim.keymap.set("n", "<leader>t", "<cmd>ToggleTerm direction=float<cr>", { desc = "Toggle terminal" })
-- Escape from terminal mode
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

-- GitSigns
vim.keymap.set("n", "]h", "<cmd>Gitsigns next_hunk<cr>", { desc = "Next hunk" })
vim.keymap.set("n", "[h", "<cmd>Gitsigns prev_hunk<cr>", { desc = "Previous hunk" })
vim.keymap.set("n", "<leader>hs", "<cmd>Gitsigns stage_hunk<cr>", { desc = "Stage hunk" })
vim.keymap.set("n", "<leader>hp", "<cmd>Gitsigns preview_hunk<cr>", { desc = "Preview hunk" })
vim.keymap.set("n", "<leader>hus", "<cmd>Gitsigns undo_stage_hunk<cr>", { desc = "Undo stage hunk" })

-- Neogit
vim.keymap.set("n", "<leader>gg", "<cmd>Neogit<cr>", { desc = "Show Neogit UI" })
vim.keymap.set("n", "<leader>gG", function()
    local file = vim.fn.expand("%:t") -- just the filename
    require("neogit").open({ cwd = vim.fn.expand("%:p:h") })
    vim.defer_fn(function()
        vim.fn.search(file, "w")
    end, 100)
end, { desc = "Show Neogit UI (focus current file)" })

-- Hop
vim.keymap.set("n", "<leader>z", "<cmd>HopChar1<cr>", { desc = "Hop to character" })

-- Oil
-- keymaps when oil is focus are managed in the plugin file
vim.keymap.set("n", "<leader>o", "<cmd>Oil<cr>", { desc = "Open Oil" })

-- Treesitter textobjects
vim.keymap.set({ "x", "o" }, "af", function()
    require "nvim-treesitter-textobjects.select".select_textobject("@function.outer", "textobjects")
end, { desc = "Select outer function" })
vim.keymap.set({ "x", "o" }, "if", function()
    require "nvim-treesitter-textobjects.select".select_textobject("@function.inner", "textobjects")
end, { desc = "Select inner function" })
vim.keymap.set({ "x", "o" }, "ac", function()
    require "nvim-treesitter-textobjects.select".select_textobject("@class.outer", "textobjects")
end, { desc = "Select outer class" })
vim.keymap.set({ "x", "o" }, "ic", function()
    require "nvim-treesitter-textobjects.select".select_textobject("@class.inner", "textobjects")
end, { desc = "Select inner class" })
vim.keymap.set({ "n", "x", "o" }, "]f", function()
    require("nvim-treesitter-textobjects.move").goto_next_start("@function.outer", "textobjects")
end, { desc = "Next function start" })
vim.keymap.set({ "n", "x", "o" }, "[f", function()
    require("nvim-treesitter-textobjects.move").goto_previous_start("@function.outer", "textobjects")
end, { desc = "Previous function start" })
vim.keymap.set({ "n", "x", "o" }, "]c", function()
    require("nvim-treesitter-textobjects.move").goto_next_start("@class.outer", "textobjects")
end, { desc = "Next class start" })
vim.keymap.set({ "n", "x", "o" }, "[c", function()
    require("nvim-treesitter-textobjects.move").goto_previous_start("@class.outer", "textobjects")
end, { desc = "Previous class start" })

-- Treesj
vim.keymap.set('n', '<leader>m', require('treesj').toggle, { desc = 'Toggle split/join' })
-- For extending default preset with `recursive = true`
vim.keymap.set('n', '<leader>M', function()
    require('treesj').toggle({ split = { recursive = true } })
end, { desc = 'Toggle split/join recursively' })

-- nvim-surround
vim.keymap.set("n", "sa", "<plug>(nvim-surround-normal)", { desc = "add surrounding in normal mode" })
vim.keymap.set("n", "sd", "<plug>(nvim-surround-delete)", { desc = "delete surrounding in normal mode" })
vim.keymap.set("n", "sc", "<plug>(nvim-surround-change)", { desc = "change surrounding in normal mode" })
vim.keymap.set("x", "s", "<plug>(nvim-surround-visual)", { desc = "add surrounding in visual mode" })
