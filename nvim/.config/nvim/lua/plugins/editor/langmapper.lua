-- Russian layout: duplicates every keymap (<leader>…, <C-…>, plugin maps) with
-- Russian letters at the same physical keys. Single Normal-mode keys (x, dd, w…)
-- are handled by 'langmap' in config/options.lua; this plugin only covers mappings.
return {
  "Wansmer/langmapper.nvim",
  lazy = false,
  priority = 1, -- must load before the plugins whose keymaps it wraps
  config = function()
    require("langmapper").setup({
      hack_keymap = true,
      -- Plugin's built-in "ru" layout, minus the three pairs |↔/  ?↔,  /↔.
      -- Those Russian characters are plain ASCII, so their translated mappings
      -- would overwrite English ones (e.g. <leader>/ grep became split-right).
      default_layout = [[~QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>`qwertyuiop[]asdfghjkl;'zxcvbnm,.]],
      layouts = {
        ru = {
          id = "com.apple.keylayout.RussianWin",
          layout = [[ЁЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮёйцукенгшщзхъфывапролджэячсмитьбю]],
        },
      },
    })

    -- Also wrap keymaps that were registered without going through vim.keymap.set
    -- (LazyVim registers its own on VeryLazy, so run after everything has loaded).
    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      callback = function()
        vim.schedule(function()
          require("langmapper").automapping({ global = true, buffer = true })
        end)
      end,
    })
  end,
}
