local M = {
   ensure_installed = {
     "javascript",
     "typescript",
     "python",
     "json",
     "java",
     "c",
     "lua",
     "make",
     "vim",
     "vimdoc",
     "query",
     "rust",
     "toml",
     "html",
     "css",
     "xml",
     "http",
     "graphql",
     "hyprlang",
     "scala",
   },
   incremental_selection = {
     enable = true,
     keymaps = {
       init_selection = "<C-space>",
       node_incremental = "<C-space>",
       scope_incremental = false,
       node_decremental = "<bs>",
     },
   },
   auto_install = true,
   highlight = {
     enable = true,
   },
   indent = { enable = true },
   autotag = { enable = true },
   playground = {
     enable = true,
   },

   textobjects = {
         select = {
             enable = true,
             lookahead = true,
             keymaps = {
                 ["=a"] = "@assignment.outer",
                 ["=i"] = "@assignment.inner",
                 ["=r"] = "@assignment.rhs",
                 ["=l"] = "@assignment.lhs",
                 ["aa"] = "@parameter.outer",
                 ["ia"] = "@parameter.inner",
                 ["af"] = "@function.outer",
                 ["if"] = "@function.inner",
                 ["ac"] = "@class.outer",
                 ["ic"] = "@class.inner",
                 ["ab"] = "@scope.outer",
                 ["ib"] = "@block.inner",
                 ["ai"] = "@conditional.outer",
                 ["ii"] = "@conditional.inner",
                 ["al"] = "@loop.outer",
                 ["il"] = "@loop.inner",
             },
             selection_modes = {
                 ["@block.inner"] = "v",
                 ["@class.inner"] = "v",
                 ["@class.outer"] = "V",
                 ["@parameter.outer"] = "v",
                 ["@function.outer"] = "V",
                 ["@conditional.outer"] = "V",
                 ["@conditional.inner"] = "V",
             },
         },
         move = {
             enable = true,
             set_jumps = true,
             goto_next_start = {
                 ["]m"] = "@function.outer",
                 ["]]"] = "@class.outer",
             },
             goto_next_end = {
                 ["]M"] = "@function.outer",
                 ["]["] = "@class.outer",
             },
             goto_previous_start = {
                 ["[m"] = "@function.outer",
                 ["[["] = "@class.outer",
             },
             goto_previous_end = {
                 ["[M"] = "@function.outer",
                 ["[]"] = "@class.outer",
             },
         },
         swap = {
             enable = true,
             swap_next = {
                 ["<leader>sw"] = "@parameter.inner",
             },
             swap_previous = {
                 ["<leader>Sw"] = "@parameter.inner",
             },
         },
   },
}

return M


