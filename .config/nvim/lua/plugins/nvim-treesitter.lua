-- vim:ft=lua
-- nvim/lua/plugins/nvim-treesitter.lua
-- @author nate zhou
-- @since 2025,2026
-- config for nvim-treesitter main branch
-- @depends: tree-sitter-cli (in arch repo)

local languages = { 'markdown',
                    'markdown_inline',
                    'regex',
                    'diff',
                    'make',
                    'bash',
                    'c',
                    'cpp',
                    'typst',
                    'matlab',
                    'python',
                    'java',
                    'go',
                    'gotmpl',
                    'zig',
                    'html',
                    'css',
                    'json',
                    'yaml',
                    'vim',
                    'lua',
}

-- nvim-treesitter 的 main 分支把查询文件放在 runtime/queries 下，
-- 而 vim-plug 只把仓库根目录加入 runtimepath，导致非 Neovim 内置语言
-- （typst、python 等）找不到 highlights.scm，表现为有解析器但无高亮。
local ts_runtime = vim.fn.stdpath('data') .. '/plugged/nvim-treesitter/runtime'
if vim.fn.isdirectory(ts_runtime .. '/queries') == 1 then
  vim.opt.runtimepath:append(ts_runtime)
end

require'nvim-treesitter'.install(languages)

vim.api.nvim_create_autocmd('FileType', {
  pattern = languages,
  callback = function() vim.treesitter.start() end,
})
