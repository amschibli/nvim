return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = { transparent_background = true },
  },

  -- Aktiver Tab (Buffer) mit eigenem Hintergrund: wegen transparent_background
  -- hat er sonst keinen und ist kaum von den anderen zu unterscheiden.
  {
    "akinsho/bufferline.nvim",
    optional = true,
    opts = function(_, opts)
      if not (vim.g.colors_name or ""):find("catppuccin") then
        return
      end
      local theme = require("catppuccin.special.bufferline").get_theme()
      opts.highlights = function()
        local C = require("catppuccin.palettes").get_palette()
        local h = theme()
        -- alle *_selected-Gruppen (Name, Icon-Rand, X, Diagnosen ...) bekommen den Hintergrund
        for name, hl in pairs(h) do
          if name:match("_selected$") then
            hl.bg = C.surface1
          end
        end
        h.buffer_selected.italic = false
        h.buffer_selected.bold = true
        h.indicator_selected.fg = C.mauve
        return h
      end
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin-mocha",
    },
  },
}
