vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- for navigating quick fix list
vim.keymap.set("n", "<C-j>", ":cnext<CR>", { silent = true })
vim.keymap.set("n", "<C-k>", ":cprev<CR>", { silent = true })

function copyCurrentPath()
  local currentPath = vim.fn.expand("%:p")
  local fileDir = vim.fn.expand("%:p:h")
  local gitRoot = vim.fn.system({"git", "-C", fileDir, "rev-parse", "--show-toplevel"}):gsub("\n", "")

  if vim.v.shell_error == 0 and gitRoot ~= "" then
    local prefix = gitRoot .. "/"
    if currentPath:sub(1, #prefix) == prefix then
      currentPath = currentPath:sub(#prefix + 1)
    end
  else
    currentPath = vim.fn.fnamemodify(currentPath, ":.")
  end

  vim.fn.setreg("+", currentPath)
end
vim.keymap.set("n", "<leader>cp", copyCurrentPath, { silent = true, desc = "Copy current file path to clipboard" })

function copyCurrentFileName()
  local currentFileName = vim.fn.expand("%:t")
  vim.fn.setreg("+", currentFileName)
end
vim.keymap.set("n", "<leader>cf", copyCurrentFileName, { silent = true, desc = "Copy current file name to clipboard" })
