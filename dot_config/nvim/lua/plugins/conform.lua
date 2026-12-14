return {
    formatters_by_ft = {
        css = { 'prettier' },
        less = { 'prettier' },
        sh = { 'shfmt' },
        javascript = { 'prettier', timeout_ms = 500 },
        javascriptreact = { 'prettier', timeout_ms = 500 },
        json = { 'prettier', timeout_ms = 500 },
        jsonc = { 'prettier', timeout_ms = 500 },
        lua = { 'stylua' },
        markdown = { 'prettier' },
        python = { 'ruff_fix', 'ruff_format' },
        scss = { 'prettier' },
        typescript = { 'prettier', timeout_ms = 500 },
        typescriptreact = { 'prettier', timeout_ms = 500 },
        yaml = { 'prettier' },
    },
}
