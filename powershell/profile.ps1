$env:VIRTUAL_ENV_DISABLE_PROMPT = 1
if (Get-Command oh-my-posh -ErrorAction SilentlyContinue) { oh-my-posh init pwsh --config "$HOME/.config/oh-my-posh/msagca.omp.json" | Invoke-Expression }

$msysTree = 'C:\msys64\usr\bin\tree.exe'
if (Test-Path -LiteralPath $msysTree) { Set-Alias -Name tree -Value $msysTree }
Remove-Variable msysTree
