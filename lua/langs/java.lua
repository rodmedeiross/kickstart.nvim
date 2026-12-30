-- Java through jdtls, which needs JDK 21 or newer to run (projects can target older versions).
-- The JDK is searched in the usual install locations of each system; set JDTLS_JAVA_HOME to force one.
-- nvim-jdtls adds the refactorings the plain LSP client cannot apply.
local MIN_JDK = 21

local jdk_locations = {
  '~/.asdf/installs/java/*',
  '~/.sdkman/candidates/java/*',
  '~/.local/share/mise/installs/java/*',
  '/Library/Java/JavaVirtualMachines/*/Contents/Home',
  '/opt/homebrew/opt/openjdk*/libexec/openjdk.jdk/Contents/Home',
  '/usr/lib/jvm/*',
  'C:/Program Files/Eclipse Adoptium/*',
  'C:/Program Files/Microsoft/jdk-*',
  'C:/Program Files/Java/*',
}

local function jdk_major(home)
  local file = io.open(vim.fs.joinpath(home, 'release'))
  if not file then
    return 0
  end
  local text = file:read '*a'
  file:close()
  return tonumber(text:match 'JAVA_VERSION="(%d+)') or 0
end

-- Among the JDKs that are new enough, the oldest one is the closest to what jdtls is built for
local function find_jdk()
  for _, home in ipairs { vim.env.JDTLS_JAVA_HOME or '', vim.env.JAVA_HOME or '' } do
    if home ~= '' and jdk_major(home) >= MIN_JDK then
      return home
    end
  end

  local best, best_major = nil, math.huge
  for _, pattern in ipairs(jdk_locations) do
    for _, home in ipairs(vim.fn.glob(vim.fs.normalize(pattern), true, true)) do
      local major = jdk_major(home)
      if major >= MIN_JDK and major < best_major then
        best, best_major = home, major
      end
    end
  end
  return best
end

local function on_attach(_, bufnr)
  local jdtls = require 'jdtls'
  local function map(mode, keys, func, desc)
    vim.keymap.set(mode, keys, func, { buffer = bufnr, desc = 'Java: ' .. desc })
  end

  map('n', '<leader>co', jdtls.organize_imports, '[O]rganize imports')
  map('n', '<leader>crv', jdtls.extract_variable, 'extract [V]ariable')
  map('n', '<leader>crc', jdtls.extract_constant, 'extract [C]onstant')
  map('v', '<leader>crv', function()
    jdtls.extract_variable(true)
  end, 'extract [V]ariable')
  map('v', '<leader>crc', function()
    jdtls.extract_constant(true)
  end, 'extract [C]onstant')
  map('v', '<leader>crm', function()
    jdtls.extract_method(true)
  end, 'extract [M]ethod')
end

return {
  requires = { { 'python3', 'python' } },
  enabled = function()
    return find_jdk() ~= nil, ('a JDK %d or newer'):format(MIN_JDK)
  end,
  treesitter = { 'java', 'groovy', 'properties', 'xml' },
  tools = { 'jdtls' },
  plugins = {
    { 'mfussenegger/nvim-jdtls', lazy = false },
  },
  lsp = function()
    local lombok = vim.fs.joinpath(require('core.platform').mason_package 'jdtls', 'lombok.jar')
    return {
      jdtls = {
        on_attach = on_attach,
        root_markers = {
          { 'mvnw', 'gradlew', 'settings.gradle', 'settings.gradle.kts', '.git' },
          { 'build.xml', 'pom.xml', 'build.gradle', 'build.gradle.kts' },
        },
        cmd_env = { JAVA_HOME = find_jdk() },
        cmd = function(dispatchers, config)
          local project = vim.fs.basename(config.root_dir or vim.fn.getcwd())
          local cmd = { require('core.platform').mason_bin 'jdtls', '-data', vim.fs.joinpath(vim.fn.stdpath 'cache', 'jdtls', 'workspace', project) }
          if vim.uv.fs_stat(lombok) then
            table.insert(cmd, '--jvm-arg=-javaagent:' .. lombok)
          end
          return vim.lsp.rpc.start(cmd, dispatchers, { cwd = config.cmd_cwd, env = config.cmd_env, detached = config.detached })
        end,
        settings = {
          java = {
            signatureHelp = { enabled = true },
            maven = { downloadSources = true },
            referencesCodeLens = { enabled = true },
            references = { includeDecompiledSources = true },
            inlayHints = { parameterNames = { enabled = 'all' } },
            format = { enabled = false },
          },
        },
      },
    }
  end,
}
