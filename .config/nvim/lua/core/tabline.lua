local M = {}
local api = vim.api

local function tab_label(tab, buf)
  -- Use CodeDiff's paths so a tab keeps its label even when its sidebar has focus.
  local lifecycle = package.loaded["codediff.ui.lifecycle"]
  if lifecycle then
    local original, modified = lifecycle.get_paths(tab)
    if modified and modified.relative ~= "" then
      return modified.relative
    end
    if original and original.relative ~= "" then
      return original.relative
    end
  end

  local name = vim.fn.bufname(buf)
  return name == "" and "[No Name]" or vim.fn.fnamemodify(name, ":~")
end

function M.render()
  local tabs = api.nvim_list_tabpages()
  local current = api.nvim_get_current_tabpage()
  local line = {}

  for number, tab in ipairs(tabs) do
    local windows = api.nvim_tabpage_list_wins(tab)
    local modified = vim.iter(windows):any(function(win)
      return vim.bo[api.nvim_win_get_buf(win)].modified
    end)
    local count = #windows > 1 and tostring(#windows) or ""
    local indicator = count .. (modified and "+" or "")
    if indicator ~= "" then
      indicator = indicator .. " "
    end
    local buf = api.nvim_win_get_buf(api.nvim_tabpage_get_win(tab))
    local label = vim.fn.strtrans(tab_label(tab, buf)):gsub("%%", "%%%%")
    local highlight = tab == current and "TabLineSel" or "TabLine"
    line[#line + 1] = ("%%#%s#%%%dT %s%s "):format(highlight, number, indicator, label)
  end

  line[#line + 1] = "%#TabLineFill#%T"
  if #tabs > 1 then
    line[#line + 1] = "%=%#TabLine#%999XX%X"
  end
  return table.concat(line)
end

return M
