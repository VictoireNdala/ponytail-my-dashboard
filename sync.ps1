# Copie le tableau de bord ponytail local vers le depot GitHub (Vercel redeploie a chaque push). N'envoie que s'il y a un changement.
$src  = "$env:USERPROFILE\.config\ponytail\band\board.html"
$repo = "$PSScriptRoot"
if (-not (Test-Path $src)) { exit 0 }
Copy-Item $src "$repo\index.html" -Force
git -C $repo add index.html
if (git -C $repo status --porcelain) {
  git -C $repo commit -q -m ("maj " + (Get-Date -Format "yyyy-MM-dd HH:mm"))
  git -C $repo push -q
}
