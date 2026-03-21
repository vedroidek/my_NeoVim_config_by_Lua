-- theme.lua
local themes = {
  dracula = {
    plugin = "dracula",
    setup = function(config)
      local dracula = require("dracula")
      dracula.setup(config)
    end,
    config = {
      transparent_bg = false,
      italic_comment = true,
      italic_keywords = false,
      bold_keywords = true,
      colors = {
        comment = "#6272a4"
      }
    }
  },
  catppuccin = {
    plugin = "catppuccin",
    setup = function(config)
      local catppuccin = require("catppuccin")
      catppuccin.setup(config)
    end,
    config = {
      flavour = "mocha",
      transparent_background = false,
      term_colors = true,
      integrations = {
        cmp = true,
        nvimtree = true,
        telescope = true,
        treesitter = true,
        which_key = true,
      }
    }
  }
}

-- Order of themes to try (can be easily modified)
local theme_order = { "dracula", "catppuccin" }

-- Generic function to setup any theme
local function setup_theme(theme_name)
  local theme = themes[theme_name]
  if not theme then
    return false
  end
  
  local has_plugin, _ = pcall(require, theme.plugin)
  if not has_plugin then
    print(string.format("%s theme not found.", theme_name))
    return false
  end
  
  local setup_ok, err = pcall(theme.setup, theme.config)
  if not setup_ok then
    print(string.format("Error setting up %s theme: %s", theme_name, err))
    return false
  end
  
  vim.cmd.colorscheme(theme_name)
  print(string.format("%s theme activated!", theme_name))
  return true
end

-- Try themes in order
local theme_set = false
for _, theme_name in ipairs(theme_order) do
  theme_set = setup_theme(theme_name)
  if theme_set then
    break
  end
end

-- Fallback to default if no theme worked
if not theme_set then
  print("No theme found. Falling back to default colorscheme.")
  vim.cmd.colorscheme("default")
end
