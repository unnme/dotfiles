-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

vim.o.relativenumber = false

-- phpactor has no diagnosticProvider capability (no error/syntax checking at
-- all); intelephense actually reports errors, which is the point of the extra.
vim.g.lazyvim_php_lsp = "intelephense"

-- Try UTF-8 first, then cp1251 (Excel/1C CSVs), so Russian files don't open as garbage.
vim.opt.fileencodings = "ucs-bom,utf-8,cp1251,default"

-- Russian (ЙЦУКЕН) layout: Normal-mode keys and <leader> mappings follow the
-- physical key positions of the English layout. Insert mode still types Russian.
do
  local ru = "ёйцукенгшщзхъфывапролджэячсмитьбю"
  local en = "`qwertyuiop[]asdfghjkl;'zxcvbnm,."
  local ru_up = "ЁЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮ"
  local en_up = '~QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>'
  local pairs_ = {}
  local function add(a, b)
    local n = vim.fn.strchars(a)
    for i = 0, n - 1 do
      local from = vim.fn.strcharpart(a, i, 1)
      local to = vim.fn.strcharpart(b, i, 1)
      -- langmap treats , ; \ as separators, so they must be escaped
      if to == "," or to == ";" or to == "\\" then
        to = "\\" .. to
      end
      pairs_[#pairs_ + 1] = from .. to
    end
  end
  add(ru, en)
  add(ru_up, en_up)
  vim.opt.langmap = table.concat(pairs_, ",")
end
