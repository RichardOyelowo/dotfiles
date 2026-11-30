---------------------------------------------------------------------
-- KEYMAP PHILOSOPHY
--
-- This file serves as both my keybindings and my Neovim cheat sheet.
--
-- Only add mappings that:
--   • improve discoverability
--   • save frequent actions
--   • expose useful plugin features
--   • are difficult to remember
--
-- Prefer LazyVim defaults unless a custom mapping provides
-- a clear improvement.
---------------------------------------------------------------------

---------------------------------------------------------------------
-- LAZYVIM DEFAULTS I USE (cheat sheet only — already mapped, don't redefine)
--
--   <Esc>            clear search highlight
--   <leader>ul / uL  toggle line numbers / relative numbers
--   <leader>,        buffers                <leader>e   explorer
--   <leader>ff / fg  find files / git files
--   <leader>sg       grep                   <leader>sR  resume last search
--   <leader>sh / sk  help / keymaps         <leader>ss  LSP symbols
--   <leader>sd       diagnostics picker
--   gd gD gr gI gy   definition / declaration / references / impl / type def
--   K / gK           hover / signature help
--   <leader>ca       code action            <leader>cr  rename
--   <leader>cf       format
--   s / S            flash jump / flash treesitter
--   ]h / [h          next / prev git hunk   <leader>gb  blame line
--   <leader>xx       diagnostics (Trouble)  <leader>xl / xq  loclist / quickfix
--   <leader>xt / xT  todo (Trouble)         ]t / [t     next / prev todo
--   <leader>qq       quit all
--   y (visual)       copy selection to system clipboard
---------------------------------------------------------------------

local map = vim.keymap.set
local opts = { silent = true }

-- Remove Neovim's built-in gr* LSP maps (0.11+); LazyVim's `gr` and
-- <leader>c* already cover them, and they cause overlap delays.
for _, key in ipairs({ "grn", "gra", "grr", "gri", "grt", "grx" }) do
  pcall(vim.keymap.del, "n", key)
end
pcall(vim.keymap.del, "x", "gra")


-- Basic keymaps
map("i", "jj", "<ESC>")
map("n", "U", "<C-r>", { desc = "Redo" })
map({ "n", "v" }, "<leader>qQ", "<cmd>q!<CR>", { desc = "Force quit (discard changes)" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal" })

map("v", "<Tab>", ">gv", opts)
map("v", "<S-Tab>", "<gv", opts)
map("n", "<Tab>", ">>", opts)
map("n", "<S-Tab>", "<<", opts)


-- File & window keymaps
map({ "n", "v" }, "<leader>ww", "<cmd>w<CR>", { desc = "Save file" })
map({ "n", "v" }, "<leader>y", "<cmd>%y+<CR>", { desc = "Copy file contents" })
map({ "n", "v" }, "<leader>h", "<cmd>split<CR>", { desc = "h split" })
map({ "n", "v" }, "<leader>v", "<cmd>vsplit<CR>", { desc = "v split" })

map({ "n", "x" }, "<leader>fm", function()
  require("conform").format({ lsp_format = "fallback" })
end, { desc = "general format file" })


-- Refactoring
map({ "n", "x" }, "<leader>Rs", function()
  require("refactoring").select_refactor()
end, { desc = "Select Refactor" })


-- CLI launcher for code running & package installations
map("n", "<leader>rr", function()
  require("config.cli_launcher").run_file()
end, { desc = "Run file" })

map("n", "<leader>ri", function()
  require("config.cli_launcher").install_package()
end, { desc = "Install package" })


-- Git
map("n", "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>", { desc = "Preview Hunk" })
map("n", "<leader>gr", "<cmd>Gitsigns reset_hunk<CR>", { desc = "Reset Hunk" })


-- Todo picker (TODO/FIX/FIXME only)
map("n", "<leader>st", function()
  Snacks.picker.todo_comments({ keywords = { "TODO", "FIX", "FIXME" } })
end, { desc = "Todo/Fix/Fixme" })


-- Markdown
map("n", "<leader>mb", "<cmd>RenderMarkdown buf_toggle<CR>", { desc = "Toggle Markdown (buffer)" })
map("n", "<leader>mr", "<cmd>RenderMarkdown toggle<CR>", { desc = "Toggle Markdown Render" })
map("n", "<leader>mp", "<cmd>MarkdownPreviewToggle<CR>", { desc = "Toggle Markdown Preview" })


-- REST requests
map("n", "<leader>ar", "<cmd>Rest run<CR>", { desc = "Run REST Request" })
map("n", "<leader>al", "<cmd>Rest last<CR>", { desc = "Run Last REST Request" })
map("n", "<leader>ao", "<cmd>Rest open<CR>", { desc = "Open REST Result" })
map("n", "<leader>ae", "<cmd>Rest env select<CR>", { desc = "Select REST Env" })
map("n", "<leader>ac", "<cmd>Rest cookies<CR>", { desc = "Open REST Cookies" })
map("n", "<leader>ag", "<cmd>Rest logs<CR>", { desc = "Open REST Logs" })


-- Debugging
-- If the dap.core extra is enabled in :LazyExtras, these are already mapped
-- (note: LazyVim uses do = Step Out, dO = Step Over — the reverse of below).
map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { desc = "Toggle Breakpoint" })
map("n", "<leader>dB", function()
  require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, { desc = "Conditional Breakpoint" })
map("n", "<leader>dc", function() require("dap").continue() end, { desc = "Debug Continue" })
map("n", "<leader>di", function() require("dap").step_into() end, { desc = "Step Into" })
map("n", "<leader>do", function() require("dap").step_over() end, { desc = "Step Over" })
map("n", "<leader>dO", function() require("dap").step_out() end, { desc = "Step Out" })
map("n", "<leader>dr", function() require("dap").repl.toggle() end, { desc = "Debug REPL" })
map("n", "<leader>dt", function() require("dap").terminate() end, { desc = "Debug Terminate" })


-- Which-key
map("n", "<leader>wK", "<cmd>WhichKey<CR>", { desc = "whichkey all keymaps" })
map("n", "<leader>wk", function()
  vim.cmd("WhichKey " .. vim.fn.input("WhichKey: "))
end, { desc = "whichkey query lookup" })
