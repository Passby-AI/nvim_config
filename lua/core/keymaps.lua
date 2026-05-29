local keymap = vim.keymap.set

-- 禁用方向键
keymap("n", "<Up>", "<Nop>")
keymap("n", "<Down>", "<Nop>")
keymap("n", "<Left>", "<Nop>")
keymap("n", "<Right>", "<Nop>")

keymap("i", "<Up>", "<Nop>")
keymap("i", "<Down>", "<Nop>")
keymap("i", "<Left>", "<Nop>")
keymap("i", "<Right>", "<Nop>")

-- 主题切换
local function toggle_bg()
  if vim.o.background == "dark" then
    vim.o.background = "light"
    print("Light Mode")
  else
    vim.o.background = "dark"
    print("Dark Mode")
  end
end

keymap("n", "<leader>tm", toggle_bg, { desc = "Toggle Theme" })