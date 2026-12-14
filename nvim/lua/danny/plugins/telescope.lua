return {
  'nvim-telescope/telescope.nvim',
  branch = 'master',
  dependencies = { 'nvim-lua/plenary.nvim' },
  config = function()
    local actions = require('telescope.actions')
    local action_state = require('telescope.actions.state')

    -- Open all <Tab>-marked entries; fall back to default select + center
    local function select_or_open_marked(prompt_bufnr)
      local picker = action_state.get_current_picker(prompt_bufnr)
      local selections = picker:get_multi_selection()
      if #selections == 0 then
        actions.select_default(prompt_bufnr)
        vim.cmd('normal! zz')
        return
      end
      actions.close(prompt_bufnr)
      for _, entry in ipairs(selections) do
        local path = entry.path or entry.filename
        if path then
          vim.cmd('edit ' .. vim.fn.fnameescape(path))
          if entry.lnum then
            pcall(vim.api.nvim_win_set_cursor, 0, { entry.lnum, math.max((entry.col or 1) - 1, 0) })
          end
          vim.cmd('normal! zz')
        end
      end
    end

    require('telescope').setup({
      defaults = {
        path_display = { "filename_first" },
        mappings = {
          i = { ["<CR>"] = select_or_open_marked },
          n = { ["<CR>"] = select_or_open_marked },
        },
      },
    })
  end
}
