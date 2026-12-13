vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(event)
        if
            event.data.spec.name == 'nvim-treesitter'
            and event.data.kind == 'update'
            and require('utils.treesitter').can_install_parsers()
        then
            vim.cmd.TSUpdate()
        end
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    callback = function(event)
        pcall(vim.treesitter.start, event.buf)
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'javascript', 'typescript' },
    callback = function()
        vim.opt_local.expandtab = true
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
    end,
})

vim.api.nvim_create_autocmd({ 'BufWritePost' }, {
    callback = function()
        require('lint').try_lint()
    end,
})
