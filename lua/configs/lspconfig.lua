require("nvchad.configs.lspconfig").defaults()

local servers = { "basedpyright", "rust_analyzer", "hyprls", "lua", "clangd" }

vim.filetype.add({
  pattern = { [".*/hypr/.%.conf"] = "hyprland" },
})
vim.lsp.enable(servers)

-- vim.lsp.config.clangd = {
--   cmd = {
--     "clangd",
--     "--background-index",
--     "--clang-tidy",
--     "--header-insertion=never",
--     -- This flag is the "magic" for ESP32. It lets clangd query the compiler
--     -- for include paths so you don't get "WiFi.h not found" errors.
--     "--query-driver=**/*xtensa-esp32-elf*",
--     -- "--extra-arg=-Wno-unknown-warning-option",
--   },
-- }

-- read :h vim.lsp.config for changing options of lsp servers
