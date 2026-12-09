if vim.fn.has("nvim-0.12") == 0 then
    error("This configuration requires Neovim 0.12+ for vim.pack")
end

vim.api.nvim_create_autocmd("PackChanged", {
    group = vim.api.nvim_create_augroup("user-pack-hooks", { clear = true }),
    callback = function(event)
        local data = event.data
        if data.kind ~= "install" and data.kind ~= "update" then
            return
        end
        if data.spec.name == "telescope-fzf-native.nvim" then
            local result = vim.system({ "make" }, { cwd = data.path, text = true }):wait()
            if result.code ~= 0 then
                error("Failed to build telescope-fzf-native.nvim:\n" .. result.stdout .. result.stderr)
            end
        elseif data.spec.name == "nvim-treesitter" and data.kind == "update" then
            vim.cmd.packadd("nvim-treesitter")
            require("nvim-treesitter").update()
        end
    end,
})

vim.pack.add({
    { src = "https://github.com/folke/tokyonight.nvim" },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim" },
    { src = "https://github.com/nvim-telescope/telescope.nvim", version = "v0.2.0" },
    { src = "https://github.com/nvim-mini/mini.nvim", version = vim.version.range("*") },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
    { src = "https://github.com/norcalli/nvim-colorizer.lua" },
    { src = "https://github.com/alexghergh/nvim-tmux-navigation" },
    { src = "https://github.com/mason-org/mason.nvim" },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/folke/lazydev.nvim" },
    { src = "https://github.com/mason-org/mason-lspconfig.nvim" },
    { src = "https://github.com/esmuellert/codediff.nvim" },
}, { confirm = false, load = true })

require("plugins.tokyonight")()
require("plugins.codediff")()
require("plugins.mini")()
require("plugins.telescope")()
require("plugins.treesitter")()
require("plugins.colorizer")()
require("plugins.tmux-navigation")()
require("plugins.mason-lspconfig")()
