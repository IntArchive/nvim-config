return {
  "folke/flash.nvim",
  opts = {
    -- How labels are displayed
    labels = "asdfghjklqwertyuiopzxcvbnm",

    -- Search behavior
    search = {
      multi_window = true, -- search across all visible windows
      forward = true, -- search forward by default
      wrap = true, -- wrap around end of file
      incremental = false, -- don't use incremental search
    },

    -- Jump behavior
    jump = {
      jumplist = true, -- add to jumplist (so <C-o> works)
      pos = "start", -- jump to start of match ("start"|"end"|"range")
      autojump = false, -- auto-jump if only one match
    },

    -- Label appearance
    label = {
      uppercase = false, -- allow uppercase labels
      current = true, -- show label on current match
      after = true, -- show label after match
      before = false, -- show label before match
      style = "overlay", -- "eol" | "overlay" | "right_align" | "inline"
      reuse = "lowercase", -- reuse labels: "lowercase"|"all"|"none"
      rainbow = {
        enabled = false, -- rainbow-color labels by distance
        shade = 5,
      },
    },

    -- Highlight groups
    highlight = {
      backdrop = true, -- dim the rest of the screen
      matches = true, -- highlight matches
      priority = 5000,
      groups = {
        match = "FlashMatch",
        current = "FlashCurrent",
        backdrop = "FlashBackdrop",
        label = "FlashLabel",
      },
    },

    -- Modes
    modes = {
      -- Config for `s` key (regular jump)
      search = {
        enabled = true,
      },
      -- Config for `f`/`F`/`t`/`T` (enhanced built-in motions)
      char = {
        enabled = true,
        keys = { "f", "F", "t", "T", ";", "," },
        char_actions = function(motion)
          return {
            [";"] = "next",
            [","] = "prev",
          }
        end,
        highlight = { backdrop = false },
        jump = { register = false },
      },
      -- Treesitter mode
      treesitter = {
        labels = "abcdefghijklmnopqrstuvwxyz",
        jump = { pos = "range", autojump = true },
        label = { before = true, after = true, style = "inline" },
      },
    },
  },
}
