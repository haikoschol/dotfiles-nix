local M = {}

local function on_attach(_, bufnr)
  local map = function(lhs, rhs, desc)
    vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
  end

  map("gd", vim.lsp.buf.definition, "Go to definition")
  map("gD", vim.lsp.buf.declaration, "Go to declaration")
  map("gr", vim.lsp.buf.references, "Find usages")
  map("gi", vim.lsp.buf.implementation, "Go to implementation")
  map("K", vim.lsp.buf.hover, "Show documentation")
  map("<leader>ca", vim.lsp.buf.code_action, "Code action")
  map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
  map("<leader>cf", function()
    vim.lsp.buf.format({ async = true })
  end, "Format with gopls")
end

function M.setup()
  vim.diagnostic.config({
    virtual_text = false,
    signs = true,
    underline = true,
  })

  vim.lsp.config("gopls", {
    cmd = { "gopls" },
    filetypes = { "go" },
    root_markers = { { "go.work", "go.mod" }, ".git" },
    on_attach = on_attach,
    capabilities = vim.lsp.protocol.make_client_capabilities(),
    settings = {
      gopls = {
        completeUnimported = true,
        analyses = { unusedparams = true },
      },
    },
  })
  vim.lsp.enable("gopls")
end

return M
