return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate", 
  config = function()
    -- 使用 pcall 安全加载，如果找不到模块则悄悄退出，不弹红字报错
    local status_ok, configs = pcall(require, "nvim-treesitter.configs")
    if not status_ok then
      return
    end

    configs.setup({
      ensure_installed = { 
        "c", "lua", "vim", "vimdoc", "query", 
        "javascript", "typescript", "python", 
        "html", "css", "markdown", "markdown_inline",
        "bash", "json", "yaml"
      },
      sync_install = false,
      auto_install = true,
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
      },
      indent = {
        enable = true,
      },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<CR>",
          node_incremental = "<CR>",
          node_decremental = "<BS>",
          scope_incremental = "<TAB>",
        },
      },
    })
  end
}