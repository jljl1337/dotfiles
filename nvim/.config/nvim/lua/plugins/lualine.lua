return {
    'nvim-lualine/lualine.nvim',
    dependencies = {
        'nvim-tree/nvim-web-devicons',
        'milanglacier/minuet-ai.nvim',
    },
    event = 'VeryLazy',
    config = function()
        require('lualine').setup({
            options = {
                icons_enabled = true,
                theme = 'auto',
                component_separators = { left = '', right = '' },
                section_separators = { left = '', right = '' },
                globalstatus = true,
            },
            sections = {
                lualine_a = { 'mode' },
                lualine_b = { 'branch', 'diff', 'diagnostics' },
                lualine_c = { 'filename' },
                lualine_x = {
                    { require('minuet.lualine') }, -- AI request indicator
                    'encoding',
                    'fileformat',
                    'filetype',
                },
                lualine_y = {
                    'progress',
                    'location',
                },
                lualine_z = {
                    {
                        function()
                            return os.date('%I:%M %p')
                        end,
                        icon = '',
                    },
                },
            },
        })
    end,
}
