return {
    { -- This helps with php/html for indentation
        'captbaritone/better-indent-support-for-php-with-html',
    },
    { -- This generates docblocks
        'kkoomen/vim-doge',
        build = ':call doge#install()'
    },
    { -- Git plugin
        'tpope/vim-fugitive',
    },
    { -- Show historical versions of the file locally
        'mbbill/undotree',
    },
    { -- Show CSS Colors
        'brenoprata10/nvim-highlight-colors',
        config = function()
            require('nvim-highlight-colors').setup({})
        end
    },
    {
        "dccsillag/magma-nvim",
        build = ":UpdateRemotePlugins",
        config = function()
            vim.g.magma_automatically_open_output = false -- mostrar resultados automáticamente
            vim.g.magma_image_provider = "none"           -- si quieres imágenes (requiere ueberzug)
            vim.g.magma_floating_window = false
            vim.g.magma_copy_output = true
        end
    },
}
