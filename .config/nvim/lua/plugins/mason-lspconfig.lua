return function()
    require("mason").setup()
    require("lazydev").setup({
        library = {
            { path = "${3rd}/luv/library", words = { "vim%.uv" } },
        },
    })
    require("mason-lspconfig").setup({
        ensure_installed = {
            "clangd",
            "lua_ls",
            "rust_analyzer",
        },
    })
end
