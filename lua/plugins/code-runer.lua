return {
    "CRAG666/code_runner.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
        require("code_runner").setup({
            filetype = {
                java = {
                    "cd $dir &&",
                    "javac $fileName &&",
                    "java $fileNameWithoutExt",
                },
                python = "python3 -u",
                javascript = "node",
                c = "gcc $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt",
                cpp = "g++ $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt",
            },
        })

        vim.keymap.set("n", "<F5>", ":RunCode<CR>", { silent = true })
    end,
}
