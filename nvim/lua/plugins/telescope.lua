local function find_folders()
    require('telescope.builtin').find_files({
        find_command = { 'fd', '--type', 'd', '--hidden', '--follow', '--exclude', '.git' },
        prompt_title = 'Find Folders',
    })
end

return {
    'nvim-telescope/telescope.nvim',
    dependencies = {
        'nvim-lua/plenary.nvim',
        {
            "nvim-telescope/telescope-fzf-native.nvim",
            build = "make",
        },
    },
    opts = {
        defaults = {
            layout_config = {
                vertical = { width = 0.95, height = 0.95 },
            },
            layout_strategy = 'vertical',
            preview = {
                filesize_limit = 0.55,
                timeout = 50
            },
        },
    },
    keys = {
        { '<leader>sf', function() require('telescope.builtin').fd({ hidden = true }) end, desc = 'Find files' },
        { '<leader>sF', find_folders, desc = 'Find folders' },
        -- include hidden files in live_grep, except .git, node_modules, vendor
        { '<leader>sg', function() require('telescope.builtin').live_grep(
            { additional_args = function() return { '--hidden', '--glob', '!.git/*', '--glob', '!node_modules/*', '--glob', '!vendor/*' } end }
        ) end, desc = 'Grep' },
        { '<leader><leader>', function() require('telescope.builtin').buffers() end, desc = 'Find buffer' },
        { '<leader>/', function() require('telescope.builtin').current_buffer_fuzzy_find() end, desc = 'Find in current buffer' },
        { '<leader>?', function() require('telescope.builtin').oldfiles() end, desc = 'Find old files' },
        { '<leader>sr', function() require('telescope.builtin').resume() end, desc = 'Resume search' },
        -- scroll in preview window
        { '<C-j>', function() require('telescope.actions').cycle_history_next() end, mode = 'i', desc = 'Next history' },
        { '<C-k>', function() require('telescope.actions').cycle_history_prev() end, mode = 'i', desc = 'Previous history' },
    },
    config = function(_, opts)
        local telescope = require("telescope")
        
        telescope.setup(opts)
        telescope.load_extension("fzf")
    end,
}
