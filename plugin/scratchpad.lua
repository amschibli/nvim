-- Scratchpad.md: save on every change, no swap file
local group = vim.api.nvim_create_augroup("scratchpad", { clear = true })

vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
  group = group,
  pattern = "Scratchpad.md",
  callback = function(args)
    vim.bo[args.buf].swapfile = false
    vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI", "TextChangedP" }, {
      group = group,
      buffer = args.buf,
      command = "silent! write",
    })
  end,
})
