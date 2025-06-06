require("nvchad.configs.lspconfig").defaults()

local lspconfig = require "lspconfig"

local servers = { "basedpyright", "rust_analyzer", "hyprls", "lua" }
vim.lsp.enable(servers)

local nvlsp = require "nvchad.configs.lspconfig"

vim.filetype.add({
  pattern = { [".*/hypr/.%.conf"] = "hyprland" },
})

for _, lsp in ipairs(servers) do
  lspconfig[lsp].setup {
    on_attach = nvlsp.on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  }
end

lspconfig.basedpyright.setup {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  filetypes = { "python" }
}

lspconfig.rust_analyzer.setup {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  filetypes = { "rust" },
  settings = {
    ['rust-analyzer'] = {
      diagnostica = {
        enable = true
      }
    }
  }
}
-- read :h vim.lsp.config for changing options of lsp servers
