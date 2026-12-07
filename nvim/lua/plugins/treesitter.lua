-- vim.defer_fn(function()
--   require("nvim-treesitter").setup({
--     ensure_installed = {
--       "c",
--       "cpp",
--       "lua",
--       "python",
--       "tsx",
--       "javascript",
--       "typescript",
--       "bash",
--       "php",
--     },
--   })
-- end, 0)
--
return {
    'nvim-treesitter/nvim-treesitter',
    build = ":TSUpdate",
}
