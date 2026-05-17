Instructions pour pousser ce projet vers GitHub

1) Vérifiez l'URL du dépôt distant souhaité:

   https://github.com/pythonworlddev2024-sketch/UML-project.git

2) Commandes recommandées (exécuter depuis la racine du projet):

```powershell
git init
git add -A
git commit -m "Initial commit from local workspace"
git branch -M main
git remote add origin https://github.com/pythonworlddev2024-sketch/UML-project.git
git push -u origin main
```

3) Si votre Git demande des identifiants, utilisez l'authentification via GitHub (méthode recommandée):

- Configurez le Credential Manager (Windows) ou utilisez `git credential` pour éviter d'exposer votre token.

4) Méthode alternative (token inline) — moins sûre, à éviter si possible:

```powershell
git push https://<USERNAME>:<PERSONAL_ACCESS_TOKEN>@github.com/pythonworlddev2024-sketch/UML-project.git main
```

Remarque: Pour créer un Personal Access Token (PAT): GitHub → Settings → Developer settings → Personal access tokens → Generate new token. Donnez la portée `repo`.

5) Script PowerShell inclus (`push_to_github.ps1`) : il vous demandera votre nom d'utilisateur et votre PAT, puis poussera.

Si vous voulez, je peux exécuter les commandes ici **si** vous me fournissez temporairement l'accès (non recommandé). Il est plus sûr d'exécuter le script localement.
