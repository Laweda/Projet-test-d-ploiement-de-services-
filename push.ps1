# Demande le message de commit à l'utilisateur et le stocke dans la variable $message
$message = Read-Host "Entrez votre message de commit"

# Vérifie que le message n'est pas vide (optionnel mais recommandé)
if ([string]::IsNullOrWhiteSpace($message)) {
    Write-Host "Erreur : le message de commit ne peut pas être vide." -ForegroundColor Red
    exit 1
}

git add .
git commit -m "$message"
git push