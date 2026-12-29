local map = vim.keymap.set
local telescope = require("telescope.builtin")
vim.g.mapleader = " "

map("n", "<CR>", function() end)

-- Core
map("n", "<leader>l", "<CMD>Lazy<CR>")
map("n", "<leader>ma", "<CMD>Mason<CR>")
map("n", ";", ":")
map("v", ";", ":")

-- Movement
map("v", "J", "dpV")
map("v", "K", "dkPV")
map("n", "j", "gj")
map("n", "k", "gk")
map("n", "<C-n>", vim.cmd.bnext)
map("n", "<C-A-n>", vim.cmd.bprev)
map("n", "<leader>x", function()
    local bufs = vim.fn.getbufinfo({ buflisted = 1 })
    if #bufs > 1 then
        vim.cmd("bp | bd #")
    else
        vim.cmd("bd")
    end
end)

-- Windows
map("n", "<M-h>", "<C-W><", { noremap = true })
map("n", "<M-j>", "<C-W>-", { noremap = true })
map("n", "<M-k>", "<C-W>+", { noremap = true })
map("n", "<M-l>", "<C-W>>", { noremap = true })
map("n", "<leader>v", "<C-W>v", { noremap = true })
map("n", "<leader>h", "<C-W>s", { noremap = true })

-- Search
map("n", "<leader>ff", function() telescope.find_files({ hidden = true }) end, { desc = "Telescope find files" })
map("n", "<leader>b", telescope.buffers, { desc = "Telescope buffers" })
map("n", "<leader>gf",
    function()
        telescope.live_grep({
            additional_args = {
                "--hidden",
                "--glob", "!.git/",
                "--glob", "!.jj/",
            }
        })
    end,
    { desc = "Telescope grep files" })
map("n", "<leader>gc", telescope.current_buffer_fuzzy_find, { desc = "Grep current buffer" })
map("n", "<leader>mp", telescope.man_pages, { desc = "Find man pages" })
map("n", "<leader>fb", function()
    telescope.buffers({ sort_lastused = true })
end, { desc = "Find buffers" }
)
map("n", "<leader>fm", telescope.marks, { desc = "Find marks" })
map("n", "<leader>fr", telescope.registers, { desc = "Find registers" })
map("n", "<leader>ft", "<CMD>TodoTelescope keywords=TODO,FIX,FIXME<CR>", { desc = "Find todos" })
map("n", "<leader>fn", "<CMD>TodoTelescope<CR>", { desc = "Find all notes" })
map("n", "<leader>fa", function()
    require('grug-far').open()
end
, { desc = "Find and replace with grug" })

-- LSP
map("n", "<leader>rx", telescope.lsp_references, { desc = "LSP references" })
map("n", "<leader>dx", telescope.diagnostics, { desc = "Telescope diagnostics" })
map("n", "<leader>ra", vim.lsp.buf.rename, { desc = "Rename occurences" })
map("n", "<leader>ca", function()
    require("tiny-code-action").code_action()
end, { desc = "Code actions" }
)
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration", noremap = true })
map("n", "<leader>bf", "<CMD>FormatToggle<CR>", { desc = "Toggle LSP formatting for the current buffer" })
map("n", "<leader>cs", function()
    require("telescope").extensions.aerial.aerial()
end, { desc = "Code symbols" }
)

-- Debugging
local dap = require("dap")
local dap_ui = require("dapui")
map("n", "<leader>dr", "<CMD>RustLsp debuggables<CR>", { desc = "Debug Rust", nowait = true })
map("n", "<leader>dy", function()
    dap_ui.toggle()
end, { desc = "Toggle DAP UI", nowait = true }
)
map("n", "<F9>", function()
    dap.continue()
end, { desc = "Debugger continue", nowait = true }
)
map("n", "<F10>", function()
    dap.step_over()
end, { desc = "Step over", nowait = true }
)
map("n", "<F11>", function()
    dap.step_into()
end, { desc = "Step into", nowait = true }
)
map("n", "<F12>", function()
    dap.step_out()
end, { desc = "Step out", nowait = true }
)
map("n", "<leader>dd", function()
    dap.repl.clear()
end, { desc = "Clear REPL", nowait = true }
)
map("n", "<leader>db", function()
    dap.toggle_breakpoint()
end, { desc = "Toggle breakpoint", nowait = true }
)
map("n", "<leader>dl", function()
    dap.run_last()
end, { desc = "Debug last run", nowait = true }
)
map("n", "<leader>dq", function()
    dap.terminate()
    dap_ui.close()
end, { desc = "Terminate debugging", nowait = true }
)

-- Git
map("n", "<leader>gl", telescope.git_commits, { desc = "Git log" })
map("n", "<leader>gb", telescope.git_branches, { desc = "Git branches" })
map("n", "<leader>gs", telescope.git_status, { desc = "Git status" })

-- Screenshot
map("v", "<leader>sc", function()
    require("nvim-silicon").clip()
    vim.schedule(function()
        vim.api.nvim_input('<Esc>')
    end)
end, { desc = "Copy Silicon screenshot to clipboard" }
)

-- Misc
map("v", "<leader>y", '"+y', { noremap = true, silent = true, desc = "Yank to system clipboard" })
map("n", "<leader>st", "<CMD>Telescope themes<CR>", { desc = "Switch colorscheme" })
map("n", "<esc>", vim.cmd.noh)
map("n", "<leader>u", "<CMD>UndotreeToggle<CR>", { desc = "Undo tree" })
map("n", "<leader>rs", "<CMD>colorscheme pywal16<CR>", { desc = "Pywal" })
map("n", "<leader>z", require('simple-zoom').toggle_zoom, { desc = "Zoom" })
