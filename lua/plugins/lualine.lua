return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  opts = {
    options = {
      theme = "catppuccin-mocha", -- uses your exact catppuccin palette
      component_separators = "",
      section_separators = {
        left = "", -- rounded pill left cap
        right = "", -- rounded pill right cap
      },
      globalstatus = true,
    },
    sections = {
      lualine_a = { "mode" }, -- NORMAL / INSERT pill (left)
      lualine_b = { "branch" }, -- git branch
      lualine_c = {
        {
          "filename",
          path = 1, -- show relative path like the screenshot
          symbols = {
            modified = "●",
            readonly = "",
            unnamed = "[No Name]",
          },
        },
      },
      lualine_x = {
        { "encoding" },
        { "fileformat" },
        { "filetype" }, -- filetype pill (right side)
      },
      lualine_y = { "progress" },
      lualine_z = { "location" }, -- line:col pill (right)
    },
    inactive_sections = {
      lualine_a = {},
      lualine_b = {},
      lualine_c = { "filename" },
      lualine_x = { "location" },
      lualine_y = {},
      lualine_z = {},
    },
  },
}
