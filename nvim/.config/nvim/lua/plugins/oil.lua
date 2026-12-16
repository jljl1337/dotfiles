return {
    'stevearc/oil.nvim',
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
        use_default_keymaps = false,
        keymaps = {
            ["g?"] = { "actions.show_help", mode = "n" },
            ["<CR>"] = "actions.select",
            -- ["<C-s>"] = { "actions.select", opts = { vertical = true } },
            -- ["<C-h>"] = { "actions.select", opts = { horizontal = true } },
            -- ["<C-t>"] = { "actions.select", opts = { tab = true } },
            -- ["<C-p>"] = "actions.preview",
            ["<C-c>"] = { "actions.close", mode = "n" },
            ["<C-r>"] = "actions.refresh",
            -- ["-"] = { "actions.parent", mode = "n" },
            -- ["_"] = { "actions.open_cwd", mode = "n" },
            -- ["`"] = { "actions.cd", mode = "n" },
            -- ["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
            -- ["gs"] = { "actions.change_sort", mode = "n" },
            -- ["gx"] = "actions.open_external",
            -- ["g."] = { "actions.toggle_hidden", mode = "n" },
            -- ["g\\"] = { "actions.toggle_trash", mode = "n" },
        },
        view_options = {
            -- Show files and directories that start with "."
            show_hidden = true,
            natural_order = false,
            sort = {
                -- sort order can be "asc" or "desc"
                -- see :help oil-columns to see which columns are sortable
                { "type", "asc" },
                { "name", "asc" },
            },
        },
    },
    -- Optional dependencies
    dependencies = { "nvim-tree/nvim-web-devicons" },
    -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
    lazy = false,
}
