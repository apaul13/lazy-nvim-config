-- ~/.config/nvim/lua/config/options.lua
local opt          = vim.opt

-- Line numbers
opt.number         = true -- show line numbers
opt.relativenumber = true -- relative numbers (great for jump motions)

-- Indentation
opt.tabstop        = 2    -- 2-space tabs
opt.shiftwidth     = 2
opt.expandtab      = true -- spaces instead of tabs
opt.smartindent    = true

-- Search
opt.ignorecase     = true -- case-insensitive search...
opt.smartcase      = true -- ...unless you type a capital

-- UI
opt.cursorline     = true  -- highlight current line
opt.signcolumn     = "yes" -- always show gutter (prevents layout jumping)
opt.scrolloff      = 8     -- keep 8 lines above/below cursor
opt.wrap           = false -- no line wrapping
opt.termguicolors  = true  -- true color support
opt.splitright     = true  -- vsplit opens right
opt.splitbelow     = true  -- split opens below

-- Behavior
opt.mouse          = "a"           -- mouse support
opt.clipboard      = "unnamedplus" -- use system clipboard
opt.undofile       = true          -- persistent undo across sessions
opt.updatetime     = 250           -- faster CursorHold / gitsigns updates

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "typescriptreact", "javascriptreact", "html" },
  callback = function()
    vim.treesitter.start(0, "tsx")
    vim.keymap.set("i", ">", function()
      local line = vim.api.nvim_get_current_line()
      local col = vim.api.nvim_win_get_cursor(0)[2]
      local before = line:sub(1, col)
      local tag = before:match("<(%w+)[^>]*$")
      if tag then
        return "></" .. tag .. "><Left>" .. string.rep("<Left>", #tag + 2)
      end
      return ">"
    end, { buffer = true, expr = true })
  end,
})
