-- Runs for every Java buffer and starts (or attaches to) jdtls through nvim-jdtls.
local ok, jdtls = pcall(require, 'jdtls')
if not ok then
  return
end

local mason_jdtls = vim.fn.stdpath 'data' .. '/mason/packages/jdtls'
local root_dir = require('jdtls.setup').find_root { '.git', 'mvnw', 'gradlew', 'pom.xml', 'build.gradle' }
local project_name = vim.fn.fnamemodify(root_dir or vim.fn.getcwd(), ':p:h:t')
local workspace_dir = vim.fn.stdpath 'data' .. '/jdtls-workspace/' .. project_name

-- jdtls requires JDK 21+; look for one before falling back to whatever `java` is on PATH
local function find_java()
  local candidates = vim.fn.glob(vim.fn.expand '~/.asdf/installs/java/temurin-21*/bin/java', true, true)
  table.insert(candidates, '/opt/homebrew/opt/openjdk@21/bin/java')
  for _, path in ipairs(candidates) do
    if vim.fn.executable(path) == 1 then
      return path
    end
  end
  return 'java'
end

jdtls.start_or_attach {
  cmd = {
    find_java(),
    '-Declipse.application=org.eclipse.jdt.ls.core.id1',
    '-Dosgi.bundles.defaultStartLevel=4',
    '-Declipse.product=org.eclipse.jdt.ls.core.product',
    '-Dlog.protocol=true',
    '-Dlog.level=ALL',
    '-Xmx1g',
    '--add-modules=ALL-SYSTEM',
    '--add-opens',
    'java.base/java.util=ALL-UNNAMED',
    '--add-opens',
    'java.base/java.lang=ALL-UNNAMED',
    '-javaagent:' .. mason_jdtls .. '/lombok.jar',
    '-jar',
    vim.fn.glob(mason_jdtls .. '/plugins/org.eclipse.equinox.launcher_*.jar'),
    '-configuration',
    mason_jdtls .. '/config_mac_arm',
    '-data',
    workspace_dir,
  },
  root_dir = root_dir,
  capabilities = require('cmp_nvim_lsp').default_capabilities(),
  settings = {
    java = {
      signatureHelp = { enabled = true },
      extendedClientCapabilities = jdtls.extendedClientCapabilities,
      maven = { downloadSources = true },
      referencesCodeLens = { enabled = true },
      references = { includeDecompiledSources = true },
      inlayHints = { parameterNames = { enabled = 'all' } },
      format = { enabled = false },
    },
  },
  init_options = { bundles = {} },
}

local function map(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { buffer = true, desc = desc })
end

map('n', '<leader>co', jdtls.organize_imports, 'Java: [O]rganize imports')
map('n', '<leader>crv', jdtls.extract_variable, 'Java: extract [V]ariable')
map('v', '<leader>crv', function()
  jdtls.extract_variable(true)
end, 'Java: extract [V]ariable')
map('n', '<leader>crc', jdtls.extract_constant, 'Java: extract [C]onstant')
map('v', '<leader>crc', function()
  jdtls.extract_constant(true)
end, 'Java: extract [C]onstant')
map('v', '<leader>crm', function()
  jdtls.extract_method(true)
end, 'Java: extract [M]ethod')
