return function()
    require('nvim-treesitter').install {
        'c',
        'c_sharp',
        'cpp',
        'css',
        'haskell',
        'html',
        'javascript',
        'powershell',
        'python',
        'rust',
        'typescript',
        'tsx',
    }

    vim.treesitter.language.register('c_sharp', 'cs')
    vim.treesitter.language.register('javascript', 'javascriptreact')
    vim.treesitter.language.register('powershell', 'ps1')
    vim.treesitter.language.register('tsx', 'typescriptreact')

    vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('user-treesitter', { clear = true }),
        pattern = {
            'c', 'cs', 'cpp', 'css', 'haskell', 'html',
            'javascript', 'javascriptreact', 'ps1', 'python',
            'rust', 'typescript', 'typescriptreact',
        },
        callback = function(event)
            local lang = vim.treesitter.language.get_lang(event.match)
            local loaded, err = vim.treesitter.language.add(lang)
            if not loaded then
                vim.notify('Treesitter: ' .. err .. '. Run :TSInstall ' .. lang, vim.log.levels.WARN)
                return
            end
            vim.treesitter.start(event.buf, lang)
        end,
    })
end
