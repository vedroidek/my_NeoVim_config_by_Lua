-- theme.lua
local function setup_catppuccin()
  local has_catppuccin, catppuccin = pcall(require, "catppuccin")
  if has_catppuccin then
    local setup_ok, _ = pcall(catppuccin.setup, {
      flavour = "mocha", -- latte, frappe, macchiato, mocha
      transparent_background = false,
      term_colors = true,
      integrations = {
        cmp = true,
        nvimtree = true,
        telescope = true,
        treesitter = true,
        which_key = true,
      },
    })

    if setup_ok then
      vim.cmd.colorscheme("catppuccin")
      return true
    else
      print("Error setting up catppuccin theme. Trying Dracula...")
    end
  else
    print("catppuccin theme not found. Trying Dracula...")
  end
  return false
end

local function setup_dracula()
  local has_dracula, dracula = pcall(require, "dracula")
  if has_dracula then
    local setup_ok, _ = pcall(dracula.setup, {
      transparent_bg = false,
      italic_comment = true,
      italic_keywords = false,
      bold_keywords = true,
      -- другие настройки
    })

    if setup_ok then
      vim.cmd.colorscheme("dracula")
      return true
    else
      print("Error setting up dracula theme.")
    end
  else
    print("dracula theme not found.")
  end
  return false
end

-- Try Catppuccin first, then Dracula, then fallback to default
local theme_set =  setup_dracula() or setup_catppuccin()

if not theme_set then
  print("No theme found. Falling back to default colorscheme.")
  vim.cmd.colorscheme("default")
end
