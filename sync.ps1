# Copies the game's files that the site publishes. The privacy policy is edited in the game repo
# (nuclide\docs\privacy-policy.html); run this after changing it, then commit and push the site.
# Usage:  powershell -ExecutionPolicy Bypass -File B:\AppGames\site\sync.ps1
$site = $PSScriptRoot
$game = "B:\AppGames\nuclide"

Copy-Item "$game\docs\privacy-policy.html" "$site\atom-and-dust\privacy\index.html" -Force
Copy-Item "$game\assets\icon\store_512.png" "$site\atom-and-dust\icon.png" -Force
Copy-Item "$game\docs\store\feature-graphic-1024x500.png" "$site\atom-and-dust\feature.png" -Force
Write-Host "Site files updated from $game"
