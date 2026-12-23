return {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function()
        -- Add the languages you use
        require("nvim-treesitter").install({
            "lua",
            "vim",
            "vimdoc",
            "python",
            "javascript",
            "typescript",
            "tsx",
            "go",
        })
    end,
}
