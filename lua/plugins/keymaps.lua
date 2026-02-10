-- Define a function to open the float with your preferred settings
local function open_line_diagnostics()
    vim.diagnostic.open_float(0, { focusable = false, scope = "line" })
end

-- Set the keymap in Normal mode ('n') for all buffers
vim.keymap.set('n', '<leader>dd', open_line_diagnostics, {
    desc = "Show diagnostics for the current line"
})

-- Optional: You can also use 'K' (capital K) like a hover action
vim.keymap.set('n', 'K', open_line_diagnostics, {
    desc = "Show diagnostics (overrides default LSP hover for K)"
})

return{}
