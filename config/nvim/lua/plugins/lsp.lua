-- To set up a language server, use :Mason or :MasonInstall
return {
  "neovim/nvim-lspconfig",
  dependencies = {
    { "williamboman/mason.nvim", config = true },
    {
      "williamboman/mason-lspconfig.nvim",
      -- Automatic setup for mason-installed LSP servers
      -- See `:h mason-lspconfig-automatic-server-setup`
      opts = {},
    },
  },
  config = function()
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
      callback = function(ev)
        local map = function(keys, func, desc)
          vim.keymap.set('n', keys, func, { buffer = ev.buf, noremap = true, silent = true, desc = desc })
        end

        -- These use the tag stack, see `:h tagstack`
        map('gD', vim.lsp.buf.declaration, "Go to declaration")
        map('gd', vim.lsp.buf.definition, "Go to definition")
        map('gi', vim.lsp.buf.implementation, "Go to implementation")
        map('gr', vim.lsp.buf.references, "Go to references")
        map('<leader>lr', vim.lsp.buf.rename, "Rename symbol")
        map('<leader>la', vim.lsp.buf.code_action, "Perform code action")

        -- Override dumb indent formatting to use LSP
        vim.api.nvim_buf_create_user_command(ev.buf, 'Format', function(_)
          vim.lsp.buf.format()
        end, { desc = 'Format current buffer with LSP', force = true })
      end,
    })
  end,
}
