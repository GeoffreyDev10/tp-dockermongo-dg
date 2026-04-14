db = db.getSiblingDB("blog_db");

db.createCollection("posts", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["titre", "auteur", "vues"],
      properties: {
        titre: {
          bsonType: "string"
        },
        auteur: {
          bsonType: "string"
        },
        vues: {
          bsonType: "int"
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.posts.insertMany([
  { titre: "Bienvenue sur le blog", auteur: "Geoffrey", vues: 120 },
  { titre: "Docker pour débutants", auteur: "Alice", vues: 85 },
  { titre: "MongoDB et NoSQL", auteur: "Bob", vues: 200 },
  { titre: "Sécuriser un conteneur", auteur: "Claire", vues: 65 },
  { titre: "Créer une image personnalisée", auteur: "David", vues: 150 }
]);