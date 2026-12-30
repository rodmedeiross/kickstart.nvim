-- The only place that knows which operating system this is.
local M = {}

local uname = vim.uv.os_uname()

M.is_windows = uname.sysname:find 'Windows' ~= nil
M.is_mac = uname.sysname == 'Darwin'
M.is_linux = uname.sysname == 'Linux'
M.is_linux_arm = M.is_linux and uname.machine == 'aarch64'

-- Folder of a package installed by Mason
function M.mason_package(name)
  return vim.fs.joinpath(vim.fn.stdpath 'data', 'mason', 'packages', name)
end

-- Executable installed by Mason. Resolved through PATH so Windows gets its .cmd launcher.
function M.mason_bin(name)
  local found = vim.fn.exepath(name)
  if found ~= '' then
    return found
  end
  return vim.fs.joinpath(vim.fn.stdpath 'data', 'mason', 'bin', name)
end

-- First of the given executables found on PATH, or nil
function M.first_executable(names)
  for _, name in ipairs(names) do
    if vim.fn.executable(name) == 1 then
      return name
    end
  end
  return nil
end

-- Visual Studio Build Tools are usable without being on PATH
function M.has_msvc()
  local program_files = vim.env['ProgramFiles(x86)']
  if not program_files then
    return false
  end
  return vim.uv.fs_stat(vim.fs.joinpath(program_files, 'Microsoft Visual Studio', 'Installer', 'vswhere.exe')) ~= nil
end

-- macOS always ships /usr/bin/java, a stub that only works once a JDK is installed
function M.has_java()
  local java = vim.fn.exepath 'java'
  if java == '' then
    return false
  end
  if M.is_mac and java == '/usr/bin/java' then
    local jdks = vim.fn.glob('/Library/Java/JavaVirtualMachines/*', true, true)
    vim.list_extend(jdks, vim.fn.glob(vim.fs.normalize '~/Library/Java/JavaVirtualMachines/*', true, true))
    return #jdks > 0
  end
  return true
end

return M
