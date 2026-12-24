# Environnement de développement JSP – Travaux pratiques

Bienvenue dans l'environnement de développement du cours **Développement Web Dynamique (JSP / Servlet)**.

Ce projet vous permet de développer et d'exécuter des applications Java Web directement dans votre navigateur, sans installer Java, Maven ou Tomcat sur votre ordinateur.

Chaque étudiant disposera de son propre dépôt GitHub et de son propre environnement de développement GitHub Codespaces.

---

## 1. Créer votre propre dépôt GitHub

Vous devez d'abord créer une copie personnelle du projet fourni par votre enseignante.

1. Ouvrez le dépôt modèle :  
   https://github.com/mouhibnora-star/web-dynamique

2. Cliquez sur le bouton **Use this template**.

3. Sélectionnez **Create a new repository**.

4. Donnez un nom à votre dépôt, par exemple :

   `jsp-nom-prenom`

5. Choisissez **Public** ou **Private**, selon les consignes de votre enseignante.

6. Cliquez sur **Create repository**.

Vous disposez maintenant de votre propre copie du projet.

**Important :** travaillez toujours dans votre dépôt personnel et non directement dans le dépôt modèle de l'enseignante.

---

## 2. Créer votre environnement GitHub Codespaces

Depuis votre nouveau dépôt :

1. Cliquez sur le bouton vert **Code**.
2. Sélectionnez l'onglet **Codespaces**.
3. Cliquez sur **Create codespace on main**.

GitHub va préparer automatiquement votre environnement de travail.

L'installation comprend :

- Java JDK 17 ;
- Apache Maven ;
- Apache Tomcat 9 ;
- La configuration nécessaire à l'exécution des applications JSP et Servlet.

**Important :** lors de la première création, cette opération peut prendre quelques minutes. Attendez que l'environnement soit complètement chargé avant de continuer.

---

## 3. Lancer votre application JSP

Une fois votre Codespace ouvert :

1. Ouvrez le terminal intégré.
2. Vérifiez que vous êtes dans le dossier du projet.
3. Exécutez la commande suivante :

```bash
./run.sh
```

Ce script réalise automatiquement les opérations suivantes :

- Compilation du projet Java avec Maven ;
- Génération du fichier WAR ;
- Déploiement de l'application dans Tomcat ;
- Démarrage du serveur Web.

Vous n'avez pas besoin de lancer Tomcat manuellement.

---

## 4. Accéder à votre application dans le navigateur

Après le démarrage de Tomcat :

1. Ouvrez l'onglet **PORTS**, situé en bas de Codespaces.
2. Repérez le port **8080**.
3. Cliquez sur l'adresse correspondante ou sur l'option **Open in Browser**.

Votre application est accessible à l'adresse :

```text
https://VOTRE-ADRESSE-CODESPACE/cours-jsp-master/
```

L'adresse exacte est générée automatiquement par GitHub Codespaces.

---

## 5. Modifier votre projet

Vous pouvez maintenant commencer à travailler sur votre application Web.

Les fichiers principaux se trouvent dans :

```text
src/
└── main/
    ├── java/
    └── webapp/
        └── index.jsp
```

Vous pouvez notamment :

- Modifier les pages JSP ;
- Ajouter de nouvelles pages JSP ;
- Créer des classes Java ;
- Développer des Servlets ;
- Connecter votre application à une base de données.

Après chaque modification, relancez :

```bash
./run.sh
```

Votre application sera recompilée et redéployée.

---

## 6. Enregistrer votre travail sur GitHub

Pour sauvegarder vos modifications dans votre dépôt personnel, utilisez les commandes suivantes dans le terminal :

```bash
git add .
git commit -m "Travail pratique JSP"
git push
```

Explication :

- `git add .` : prépare les fichiers modifiés ;
- `git commit` : enregistre une version de votre travail ;
- `git push` : envoie vos modifications vers votre dépôt GitHub.

Pensez à sauvegarder régulièrement votre travail.

---

## 7. Quelques commandes utiles

| Commande | Fonction |
|---|---|
| `./run.sh` | Compiler et lancer l'application |
| `mvn clean package` | Compiler et générer le fichier WAR |
| `git status` | Vérifier l'état des modifications |
| `git add .` | Préparer les modifications |
| `git commit -m "message"` | Enregistrer une version |
| `git push` | Envoyer les modifications sur GitHub |

---

## 8. Consignes importantes

- Chaque étudiant doit utiliser son propre compte GitHub.
- Chaque étudiant doit créer son propre dépôt à partir du modèle.
- Ne travaillez pas directement dans le dépôt de l'enseignante.
- N'utilisez pas plusieurs Codespaces pour le même projet sans nécessité.
- Avant de fermer votre session, vérifiez que vos modifications importantes sont enregistrées et envoyées sur GitHub.
- Votre dépôt GitHub conserve votre code même lorsque votre Codespace est arrêté.

---

**Bon travail et bon apprentissage du développement Web dynamique !**
