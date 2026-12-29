-- Paste clipboard images (e.g. a hyprshot screenshot) into CodeCompanion chats.
-- The chat parser turns markdown links into context on send, and the claude_code
-- ACP adapter has vision enabled, so the image is sent to Claude as an attachment.
return {
  {
    "HakonHarnes/img-clip.nvim",
    -- <leader>p is yanky's history (LazyVim default), so bind inside the ai group (chat buffers only)
    keys = {
      { "<leader>ap", "<cmd>PasteImage<cr>", ft = "codecompanion", desc = "Paste image from clipboard" },
    },
    cmd = { "PasteImage" },
    opts = {
      filetypes = {
        codecompanion = {
          -- Keep screenshots out of the project tree (the default is ./assets in cwd)
          dir_path = vim.fn.stdpath("cache") .. "/codecompanion/images",
          prompt_for_file_name = false,
          -- The parser can't read paths with spaces, so keep the absolute path in a plain link
          -- img-clip always pastes its template on a new line, so insert the link at the cursor here
          -- and return an empty template, which tells img-clip there is nothing left to paste
          template = function(args)
            local after_cursor = vim.api.nvim_get_mode().mode:sub(1, 1) ~= "i"
            vim.api.nvim_put({ "[Image](" .. args.file_path .. ")" }, "c", after_cursor, true)
            return ""
          end,
          use_absolute_path = true,
          -- Stay in normal mode after pasting (img-clip enters insert mode by default)
          insert_mode_after_paste = false,
        },
      },
    },
  },
}
