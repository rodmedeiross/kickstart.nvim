-- Mason downloads the external tools every language in lua/langs asks for
return {
  'WhoIsSethDaniel/mason-tool-installer.nvim',
  lazy = false,
  dependencies = { { 'mason-org/mason.nvim', opts = {} } },
  opts = function()
    return { ensure_installed = require('langs').tools() }
  end,
}
