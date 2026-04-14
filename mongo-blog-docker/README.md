# 🐳 Mongo Blog - Conteneurisation Docker

## 📌 Description

Ce projet consiste à créer une image Docker personnalisée basée sur MongoDB.
Au lancement du conteneur, une base de données fonctionnelle pour un moteur de blog est automatiquement initialisée.

---

## 🚀 Fonctionnalités

* Création automatique de la base **`blog_db`**
* Création de la collection **`posts`**
* Insertion de **5 articles de test**
* Mise en place d’un **JSON Schema Validator**
* Refus des données invalides (types stricts)
* Exécution sécurisée du service MongoDB (non root)
* Script de vérification automatisé (`check-status.sh`)

---

## 🛠️ Technologies utilisées

* Docker
* MongoDB
* JavaScript (initialisation DB)
* Bash (script de vérification)

---

## 📁 Structure du projet

```
mongo-blog-docker/
├── Dockerfile
├── init-blog.js
├── check-status.sh
├── .env.example
└── README.md
```

---

## 🔐 Variables d’environnement

Créer un fichier `.env` à partir de `.env.example` :

```
MONGO_INITDB_ROOT_USERNAME=admin
MONGO_INITDB_ROOT_PASSWORD=admin123
```

---

## ⚙️ Build de l’image

```bash
docker build -t mongo-blog:1.0.0 .
```

---

## ▶️ Lancement du conteneur

```bash
docker run -d --name mongo-blog-container --env-file .env -p 27017:27017 mongo-blog:1.0.0
```

---

## 🧪 Vérification de la base de données

Connexion à MongoDB :

```bash
docker exec -it mongo-blog-container mongosh -u admin -p admin123 --authenticationDatabase admin
```

Puis :

```javascript
use blog_db
db.posts.find()
```

---

## ❌ Test du validateur de schéma

### Insertion valide :

```javascript
db.posts.insertOne({ titre: "Article valide", auteur: "Jean", vues: 42 })
```

### Insertion invalide (doit échouer) :

```javascript
db.posts.insertOne({ titre: 123, auteur: "Jean", vues: 42 })
```

---

## 🔍 Vérification du conteneur

```bash
docker ps
```

Vérification du processus MongoDB :

```bash
docker exec mongo-blog-container ps aux
```

➡️ Le processus `mongod` s’exécute avec l’utilisateur **mongodb**, garantissant qu’il ne tourne pas en root.

---

## 🧾 Script de vérification

Lancer le script :

```bash
bash check-status.sh
```

✔ Vérifie que :

* le conteneur est actif
* MongoDB répond
* les données sont accessibles
* le processus Mongo est présent

---

## 🐳 Docker Hub

Image disponible ici :

👉 https://hub.docker.com/r/justpepito/mongo-blog

---

## 📸 Preuves demandées

### 🔹 Données initiales
![find](screenshots/find.png)

### 🔹 Nombre de documents
![count](screenshots/count.png)

### 🔹 Erreur JSON Schema (validation)
![error](screenshots/error-schema.png)

### 🔹 Processus Mongo (non root)
![process](screenshots/process.png)

### 🔹 Push Docker Hub
![push](screenshots/docker-push.png)

---

## ✅ Conclusion

Ce projet démontre la création d’un conteneur Docker sécurisé et fonctionnel, intégrant une base MongoDB initialisée automatiquement avec des règles strictes de validation des données.

---
