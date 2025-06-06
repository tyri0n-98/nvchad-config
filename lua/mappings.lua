require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jj", "<ESC>")
map("n", "<leader>l", "$")
map("n", "<leader>h", "^")
map("v", "<leader>l", "$")
map("v", "<leader>h", "^")

map("n", "H", ":bprev<CR>")
map("n", "L", ":bnext<CR>")
map("n", "<C-n>", ":bprev<CR>")
map("n", "<C-p>", ":bnext<CR>")
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

vim.api.nvim_set_keymap("n", "<A-l>", ":vertical resize +5<CR>", { noremap = true })
vim.api.nvim_set_keymap("n", "<A-h>", ":vertical resize -5<CR>", { noremap = true })

vim.api.nvim_set_keymap("n", "<A-j>", ":resize +5<CR>", { noremap = true })
vim.api.nvim_set_keymap("n", "<A-k>", ":resize -5<CR>", { noremap = true })

map("n", "<leader><leader>", ':lua require"telescope.builtin".find_files({hidden=true})<CR>')
map("n", "<leader>b", ':lua require"telescope.builtin".buffers()<CR>')

vim.api.nvim_create_user_command("Format", function(args)
  local range = nil
  if args.count ~= -1 then
    local end_line = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
    range = {
      start = { args.line1, 0 },
      ["end"] = { args.line2, end_line:len() },
    }
  end
  require("conform").format({ async = true, lsp_format = "fallback", range = range })
end, { range = true })

map("n", "<leader>fl", ":Format<CR>")
map("n", "<leader>tt", ":lua require('base46').toggle_transparency()<CR>",
  { noremap = true, silent = true, desc = "Toggle Background Transparency" })

-- Git mappings
map("n", "<leader>gg", ":LazyGit<CR>")
map("n", "<leader>ga", ":Gitsigns blame<CR>")
map("n", "<leader>gh", ":Gitsigns next_hunk<CR>")
map("n", "<leader>gu", ":Gitsigns reset_hunk<CR>")
map("n", "<leader>gl", ":Gitsigns preview_hunk_inline<CR>")
