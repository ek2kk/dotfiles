return {
  "esmuellert/codediff.nvim",
  cmd = "CodeDiff",
  keys = {
    { "<leader>gd", "<cmd>CodeDiff<CR>", desc = "Review Git diff" },
    { "<leader>gf", "<cmd>CodeDiff history %<CR>", desc = "File history" },
  },
  init = function()
    local group = vim.api.nvim_create_augroup("CodeDiffWrap", { clear = true })

    local function wrap_panes(tab)
      local lifecycle = package.loaded["codediff.ui.lifecycle"]
      if not lifecycle then
        return
      end

      -- CodeDiff resets wrap while rendering and when its panes gain focus.
      vim.schedule(function()
        local session = lifecycle.get_session(tab)
        if not session or session.result_win then
          return
        end

        for _, win in pairs({ lifecycle.get_windows(tab) }) do
          if vim.api.nvim_win_is_valid(win) and not vim.wo[win].wrap then
            vim.wo[win].wrap = true
          end
        end
      end)
    end

    vim.api.nvim_create_autocmd("User", {
      group = group,
      pattern = "CodeDiffOpen",
      callback = function(event)
        wrap_panes(event.data.tabpage)
      end,
    })
    vim.api.nvim_create_autocmd("OptionSet", {
      group = group,
      pattern = "wrap",
      callback = function()
        if not vim.wo.wrap then
          wrap_panes(vim.api.nvim_get_current_tabpage())
        end
      end,
    })
    vim.api.nvim_create_autocmd({ "BufWinEnter", "BufEnter", "WinEnter", "FileType" }, {
      group = group,
      callback = function()
        wrap_panes(vim.api.nvim_get_current_tabpage())
      end,
    })
  end,
}
