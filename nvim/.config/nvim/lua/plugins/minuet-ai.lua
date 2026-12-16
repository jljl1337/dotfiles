-- load from env
local open_webui_url = os.getenv("OPEN_WEBUI_URL") or ""
local open_webui_api_key = os.getenv("OPEN_WEBUI_API_KEY") or ""

local open_webui_endpoint = open_webui_url .. "/ollama/v1/completions"

local opencode_api_key = os.getenv("OPENCODE_API_KEY") or ""

return {
    'milanglacier/minuet-ai.nvim',
    config = function()
        require('minuet').setup {
            virtualtext = {
                auto_trigger_ft = { '*' },
                auto_trigger_ignore_ft = { 'env', 'TelescopePrompt' },
                keymap = {
                    -- accept_line = '<Tab>'
                    accept = '<Tab>'
                },
            },

            -- provider = 'openai_fim_compatible',
            -- n_completions = 1, -- recommend for local model for resource saving
            -- context_window = 16000,
            -- throttle = 500,
            -- debounce = 100,
            -- provider_options = {
            --     openai_fim_compatible = {
            --         api_key = function() return open_webui_api_key end,
            --         name = 'Ollama',
            --         end_point = open_webui_endpoint,
            --         model = 'qwen2.5-coder:7b',
            --         optional = {
            --             max_tokens = 56,
            --             top_p = 0.9,
            --         },
            --     },

            provider = 'openai_compatible',
            n_completions = 1,
            request_timeout = 2.5,
            -- throttle = 1500, -- Increase to reduce costs and avoid rate limits
            -- debounce = 600,  -- Increase to reduce costs and avoid rate limits
            provider_options = {
                openai_compatible = {
                    api_key = function() return opencode_api_key end,
                    end_point = 'https://opencode.ai/inference/openai/v1/chat/completions',
                    model = 'deepseek-v4.1-flash',
                    name = 'Opencode',
                    optional = {
                        max_tokens = 56,
                        top_p = 0.9,
                        -- disable thinking to avoid first token latency
                        thinking = { type = 'disabled' },
                    },
                },
            },
        }
    end,
}
