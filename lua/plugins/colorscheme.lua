-- "Cyberpunk" theme: tokyonight-night base recolored to a neon palette.
-- Background lifted from near-black to a deep indigo so it's easier on the eyes,
-- with hot-pink / magenta added next to the yellow + cyan accents.
--   #161a33  deep indigo (background)
--   #fcee0a  neon yellow (keywords, primary accent)
--   #ff2a6d  hot pink    (functions-adjacent: operators, borders, cursor)
--   #00e5ff  neon cyan   (functions, info)
--   #c56bff  violet      (types)
--   #05ffa1  acid green  (strings)
--   #39c4b6  teal        (side nav, hints)
local p = {
  bg = "#161a33",
  yellow = "#fcee0a",
  pink = "#ff2a6d",
  cyan = "#00e5ff",
  violet = "#c56bff",
  green = "#05ffa1",
  teal = "#39c4b6",
  orange = "#ff9e3d",
}

return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "night",
      transparent = false,
      styles = {
        comments = { italic = true },
        keywords = { italic = true, bold = true },
        functions = { bold = true },
        sidebars = "dark",
        floats = "dark",
      },
      on_colors = function(c)
        -- surfaces (lighter indigo/purple tones)
        c.bg = p.bg
        c.bg_dark = "#11142a"
        c.bg_float = "#1d2242"
        c.bg_popup = "#1d2242"
        c.bg_sidebar = "#121530"
        c.bg_statusline = "#221a45"
        c.bg_highlight = "#232a4d"
        c.bg_visual = "#3a2a5c"
        c.bg_search = p.yellow
        c.border = "#3b3f73"
        c.border_highlight = p.pink

        -- text
        c.fg = "#e4e8ff"
        c.fg_dark = "#b8bfe6"
        c.fg_float = "#e4e8ff"
        c.fg_sidebar = p.teal
        c.fg_gutter = "#3b4070"
        c.comment = "#7a80b8"
        c.dark3 = "#565c94"
        c.dark5 = "#8a90c4"

        -- accents
        c.yellow = p.yellow
        c.orange = p.orange
        c.green = p.green
        c.green1 = p.teal
        c.green2 = "#00c98a"
        c.teal = p.teal
        c.cyan = p.cyan
        c.blue = p.cyan
        c.blue0 = "#2b6fd6"
        c.blue1 = "#7af3ff"
        c.blue2 = p.teal
        c.blue5 = "#8ff6ff"
        c.blue6 = "#bffaff"
        c.blue7 = "#3a2a5c"
        c.magenta = p.pink
        c.magenta2 = "#ff5fa2"
        c.purple = p.violet
        c.red = "#ff3355"
        c.red1 = "#e0143c"
        c.error = "#ff3355"
        c.warning = p.yellow
        c.info = p.cyan
        c.hint = p.teal
      end,
      on_highlights = function(hl, c)
        hl.Normal = { fg = c.fg, bg = p.bg }
        hl.NormalNC = { fg = c.fg, bg = p.bg }
        hl.Cursor = { fg = p.bg, bg = p.pink }
        hl.CursorLineNr = { fg = p.pink, bold = true }
        hl.LineNr = { fg = c.dark3 }
        hl.CursorLine = { bg = c.bg_highlight }
        hl.Visual = { bg = c.bg_visual }
        hl.Search = { bg = p.violet, fg = p.bg }
        hl.IncSearch = { bg = p.yellow, fg = p.bg, bold = true }
        hl.CurSearch = { bg = p.yellow, fg = p.bg, bold = true }
        hl.MatchParen = { fg = p.yellow, bg = "#4a2050", bold = true }
        hl.WinSeparator = { fg = p.pink }
        hl.FloatBorder = { fg = p.cyan, bg = c.bg_float }
        hl.FloatTitle = { fg = p.bg, bg = p.yellow, bold = true }
        hl.Pmenu = { bg = c.bg_popup, fg = c.fg }
        hl.PmenuSel = { bg = "#4a2050", fg = p.yellow, bold = true }
        hl.TelescopeBorder = { fg = p.cyan, bg = c.bg_float }
        hl.TelescopePromptBorder = { fg = p.pink, bg = c.bg_float }
        hl.TelescopePromptTitle = { fg = p.bg, bg = p.pink, bold = true }
        hl.TelescopeSelection = { bg = "#4a2050", fg = p.yellow, bold = true }
        hl.SnacksPickerBorder = { fg = p.cyan, bg = c.bg_float }
        hl.SnacksPickerTitle = { fg = p.bg, bg = p.pink, bold = true }
        hl.SnacksDashboardHeader = { fg = p.pink, bold = true }
        hl.SnacksDashboardIcon = { fg = p.cyan }
        hl.SnacksDashboardKey = { fg = p.yellow, bold = true }
        hl.SnacksDashboardDesc = { fg = p.cyan }
        hl.SnacksIndentScope = { fg = p.pink }
        hl.IblScope = { fg = p.pink }
        -- side nav (file explorer) text in teal
        local sidenav = p.teal
        hl.NormalSB = { fg = sidenav, bg = c.bg_sidebar }
        hl.NeoTreeNormal = { fg = sidenav, bg = c.bg_sidebar }
        hl.NeoTreeNormalNC = { fg = sidenav, bg = c.bg_sidebar }
        hl.NeoTreeFileName = { fg = sidenav }
        hl.NeoTreeDirectoryName = { fg = p.cyan, bold = true }
        hl.NeoTreeDirectoryIcon = { fg = p.pink }
        hl.SnacksExplorerNormal = { fg = sidenav, bg = c.bg_sidebar }
        hl.SnacksPickerFile = { fg = sidenav }
        hl.SnacksPickerDirectory = { fg = p.cyan, bold = true }
        hl.SnacksPickerDir = { fg = p.cyan }
        -- syntax
        hl.Comment = { fg = c.comment, italic = true }
        hl.String = { fg = p.green }
        hl["@string"] = { fg = p.green }
        hl["@keyword"] = { fg = p.yellow, italic = true, bold = true }
        hl["@keyword.function"] = { fg = p.pink, italic = true, bold = true }
        hl["@keyword.return"] = { fg = p.pink, italic = true, bold = true }
        hl["@keyword.import"] = { fg = p.pink, italic = true }
        hl["@function"] = { fg = p.cyan, bold = true }
        hl["@function.call"] = { fg = p.cyan }
        hl["@function.method.call"] = { fg = p.cyan }
        hl["@type"] = { fg = p.violet }
        hl["@type.builtin"] = { fg = p.violet, italic = true }
        hl["@property"] = { fg = "#7af3ff" }
        hl["@variable.member"] = { fg = "#7af3ff" }
        hl["@variable.parameter"] = { fg = p.orange, italic = true }
        hl["@constant"] = { fg = p.orange }
        hl["@number"] = { fg = p.orange }
        hl["@boolean"] = { fg = p.orange, bold = true }
        hl["@operator"] = { fg = p.pink }
        hl["@punctuation.bracket"] = { fg = "#8a90c4" }
        hl["@tag"] = { fg = p.pink }
        hl["@tag.attribute"] = { fg = p.cyan, italic = true }
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "tokyonight-night" },
  },
}
