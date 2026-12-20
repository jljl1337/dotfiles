return {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    config = function()
        require("copilot").setup({
            suggestion = {
                auto_trigger = true,
                keymap = {
                    accept = "<Tab>",
                }
            },
            filetypes = {
                ["*"] = true,
                env = false,
            },
            should_attach = function(bufnr, bufname)
                if vim.bo[bufnr].filetype == "gitcommit" then
                    return true
                end
                if not vim.bo[bufnr].buflisted then
                    return false
                end
                if vim.bo[bufnr].buftype ~= "" then
                    return false
                end
                return true
            end,
        })
    end,
}
