-- Dialogue Manager (.dialogue) scenes: a scene starts at a "~ name" line.
--   <leader>sc  pick any scene in the project (Telescope)
--   gd          on "=> name" / "=>< name": jump to that scene (<C-o> back)
--   ]] / [[     next / previous scene in the file
--   LSP (dialogue_ls) gives diagnostics, outline and completion; see bottom
vim.filetype.add { extension = { dialogue = 'dialogue' } }

vim.keymap.set('n', '<leader>sc', function()
  local root = vim.fs.root(0, '.git') or vim.fn.getcwd()
  require('telescope.builtin').grep_string {
    prompt_title = 'Scenes',
    cwd = root,
    search = '^~ ',
    use_regex = true,
    additional_args = { '--glob', '*.dialogue' },
  }
end, { desc = '[S]earch dialogue s[C]enes' })

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'dialogue',
  callback = function(ev)
    vim.bo[ev.buf].commentstring = '# %s'
    local map = function(lhs, fn, desc) vim.keymap.set('n', lhs, fn, { buffer = ev.buf, desc = desc }) end
    map('gd', function()
      local name = vim.fn.expand '<cword>'
      if vim.fn.search('^\\~ ' .. vim.fn.escape(name, '\\.*$^~[]') .. '\\s*$', 'sw') == 0 then
        vim.notify('no scene: ' .. name, vim.log.levels.WARN)
      end
    end, 'Go to scene')
    map(']]', function() vim.fn.search('^\\~ ', 'sW') end, 'Next scene')
    map('[[', function() vim.fn.search('^\\~ ', 'sbW') end, 'Previous scene')
  end,
})

-- dialogue-lsp (cybermelon/scene-explorer): jump-to-scene, outline, completion after =>, unknown-jump warnings.
local lsp = vim.fn.expand '~/repos/scene-explorer/dialogue-lsp.mjs'
if vim.fn.filereadable(lsp) == 1 then
  vim.lsp.config('dialogue_ls', { cmd = { 'node', lsp }, filetypes = { 'dialogue' }, root_markers = { 'project.godot', '.git' } })
  vim.lsp.enable 'dialogue_ls'
end
