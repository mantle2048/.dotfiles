local M = {}

function M.toggleDebugLine()
  local current_line = vim.api.nvim_win_get_cursor(0)[1]
  local current_buf = vim.api.nvim_get_current_buf()
  local current_line_content = vim.api.nvim_buf_get_lines(current_buf, current_line - 1, current_line, false)[1]
  local current_indent = current_line_content:match "^%s*"

  if current_line_content:find "import ipdb; ipdb.set_trace()" then
    vim.api.nvim_buf_set_lines(current_buf, current_line - 1, current_line, false, {})
    return
  end

  if current_line > 1 then
    local prev_line_content = vim.api.nvim_buf_get_lines(current_buf, current_line - 2, current_line - 1, false)[1]
    if prev_line_content:find "import ipdb; ipdb.set_trace()" then
      vim.api.nvim_buf_set_lines(current_buf, current_line - 2, current_line - 1, false, {})
      vim.api.nvim_win_set_cursor(0, { current_line - 1, 1 })
    else
      vim.api.nvim_buf_set_lines(
        current_buf,
        current_line - 1,
        current_line - 1,
        false,
        { current_indent .. "import ipdb; ipdb.set_trace()" }
      )
    end
  end
end

return M
