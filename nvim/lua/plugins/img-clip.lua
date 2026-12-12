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
          template = "[Image]($FILE_PATH)",
          use_absolute_path = true,
          -- Stay in normal mode after pasting (img-clip enters insert mode by default)
          insert_mode_after_paste = false,
        },
      },
    },
  },
}
