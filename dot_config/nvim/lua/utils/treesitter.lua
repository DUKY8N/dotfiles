local M = {}

function M.can_install_parsers()
    if vim.fn.has 'win32' == 0 then
        return true
    end

    return vim.fn.executable 'tree-sitter' == 1
        and vim.iter({ 'cl', 'clang', 'gcc', 'cc' }):any(function(cc)
            return vim.fn.executable(cc) == 1
        end)
end

return M
