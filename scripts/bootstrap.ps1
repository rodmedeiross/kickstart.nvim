# Installs what the editor itself needs on Windows: Neovim, git, the MSVC C compiler,
# ripgrep, fd and 7zip (Mason unpacks tools with it). Language toolchains (go, node,
# dotnet, java, ...) are yours to install; languages without their toolchain stay off.
# Safe to run again.
$ErrorActionPreference = 'Stop'

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
  Write-Error 'winget is required (App Installer from the Microsoft Store).'
}

$packages = @(
  'Neovim.Neovim',
  'Git.Git',
  'BurntSushi.ripgrep.MSVC',
  'sharkdp.fd',
  '7zip.7zip'
)

foreach ($id in $packages) {
  Write-Host "==> $id"
  winget install --id $id --exact --silent --accept-package-agreements --accept-source-agreements
}

# Treesitter parsers are compiled on this machine and need the MSVC toolchain
Write-Host '==> Microsoft.VisualStudio.2022.BuildTools (C++ workload)'
winget install --id Microsoft.VisualStudio.2022.BuildTools --exact --accept-package-agreements --accept-source-agreements `
  --override '--passive --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended'

Write-Host '==> Done. Open a new terminal, start nvim once to install plugins and tools, then run :checkhealth langs'
