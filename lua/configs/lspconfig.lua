require("nvchad.configs.lspconfig").defaults()

local servers = { "basedpyright", "rust_analyzer", "hyprls", "lua" }

vim.filetype.add({
  pattern = { [".*/hypr/.%.conf"] = "hyprland" },
})
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
