return function()
    require("telescope").setup {
        extensions = { fzf = {} }
    }
    require("telescope").load_extension("fzf")
    local builtin = require("telescope.builtin")

    vim.api.nvim_create_autocmd("VimEnter", {
        group = vim.api.nvim_create_augroup("user-telescope-startup", { clear = true }),
        once = true,
        callback = function()
            local directory = vim.api.nvim_buf_get_name(0)
            if vim.fn.isdirectory(directory) ~= 1 then
                return
            end

            vim.bo.bufhidden = "wipe"
            vim.cmd.enew()
            vim.schedule(function()
                builtin.find_files({ cwd = directory })
            end)
        end,
    })

    -- find file in working directory
    vim.keymap.set("n", "<leader>fd", builtin.find_files)
    -- grep in working directory
    vim.keymap.set("n", "<leader>sd", require("telescope.builtin").live_grep, { noremap = true, silent = true })

    -- find file in neovim config
    vim.keymap.set(
        "n",
        "<leader>fn",
        function()
            builtin.find_files {
                cwd = vim.fn.stdpath("config")
            }
        end
    )
    -- find file in neovim packages
    vim.keymap.set(
        "n",
        "<leader>fnp",
        function()
            builtin.find_files {
                cwd = vim.fs.joinpath(vim.fn.stdpath("data"), "site", "pack", "core", "opt")
            }
        end
    )

    -- find help
    vim.keymap.set("n", "<leader>fh", builtin.help_tags)

end
