
# Repo cible — modifiez si nécessaire
$repo = "https://github.com/aya-eloualid/UML-projects.git"

# Préférer les variables d'environnement si elles existent
$username = $env:GITHUB_USERNAME
$token = $env:GITHUB_TOKEN

if (-not $username) {
	$username = Read-Host "GitHub username"
}

if (-not $token) {
	$secureToken = Read-Host "Personal Access Token (input hidden)" -AsSecureString
	$token = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($secureToken))
}

$authUrl = "https://${username}:${token}@github.com/aya-eloualid/UML-projects.git"

# Initialiser le dépôt si nécessaire
if (-not (Test-Path -Path .git -PathType Container)) {
	git init
}

git add -A

# Ne pas créer de commit si rien à committer
$status = git status --porcelain
if ($status) {
	git commit -m "Initial commit from local workspace"
}

git branch -M main

# Remplacer la remote existante si nécessaire
try {
	git remote remove origin 2>$null
} catch {
	# ignore
}

git remote add origin $authUrl

git push -u origin main

Write-Host "Push terminé (ou erreur affichée ci-dessus)."
