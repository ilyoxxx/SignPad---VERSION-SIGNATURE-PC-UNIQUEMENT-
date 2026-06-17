# SignPad — Signature électronique 100% locale

Aucun serveur, aucune API, aucune connexion internet requise. Tout fonctionne et reste stocké sur votre ordinateur.

## Ce qui a changé par rapport à l'ancienne version

- Suppression complète du serveur Express, de Socket.IO, du QR code et du vérificateur de mise à jour en ligne (`signpad-updater-api`). L'application desktop et la page mobile sont maintenant totalement indépendantes l'une de l'autre.
- On signe directement sur l'écran (souris, pavé tactile ou doigt), plus besoin de scanner un QR code avec un téléphone.
- Chaque signature confirmée est enregistrée automatiquement dans un dossier **Historique**, créé tout seul au premier lancement.
- Export possible en **PNG**, **PDF** et **Word (.docx)**, pour la signature en cours ou pour n'importe quel élément de l'historique.
- Animation de démarrage « SignPad — Par Ilyes ».
- Réglage **Mode strict** (Oui/Non) : quand il est activé, les petits clics ou tapotements accidentels (sans vrai mouvement de tracé) sont automatiquement ignorés.
- Réglage **Fond transparent par défaut** (modifiable à tout moment, avant ou pendant la signature).
- Une page mobile autonome, optimisée pour le mode paysage, avec écran de confirmation « Vous avez bien signé ! ».

## Où sont stockées les signatures ?

Au premier lancement de l'application, SignPad crée automatiquement :

```
Documents/SignPad/
├── settings.json          ← vos préférences (mode strict, fond par défaut)
└── Historique/
    ├── index.json          ← la liste de toutes vos signatures
    └── signature_*.png      ← chaque signature, en image
```

Vous pouvez ouvrir ce dossier directement depuis l'application (bouton « Ouvrir le dossier Historique » dans Réglages ou Historique).

## Compiler l'application (Windows)

Prérequis : [Node.js](https://nodejs.org) installé sur votre machine.

1. Double-cliquez sur **BUILD.bat**.
2. Cela installe les dépendances (`npm install`) puis génère l'installateur (`npm run build`).
3. Le fichier d'installation `.exe` apparaît dans le dossier `dist/`.

Pour lancer l'application directement sans créer d'installateur (mode développement) : double-cliquez sur **START.bat**.

## Utiliser la page mobile (`src/mobile/index.html`)

C'est un simple fichier HTML, sans aucune dépendance ni serveur. Pour l'utiliser sur un téléphone :

- transférez le fichier `src/mobile/index.html` sur le téléphone (par e-mail, clé USB, AirDrop, Bluetooth, etc.) et ouvrez-le avec le navigateur ;
- ou déposez-le sur un hébergement statique gratuit (GitHub Pages, Netlify, etc.) si vous voulez y accéder via un lien.

⚠️ Sur cette page mobile, l'historique est stocké **dans le navigateur du téléphone** (pas de dossier sur le disque, pour des raisons de sécurité propres aux navigateurs web). Chaque signature reste néanmoins exportable individuellement en PNG, PDF ou Word.

## Dépendances utilisées

- `electron` / `electron-builder` — l'application desktop
- `pdf-lib` — génération des exports PDF
- `docx` — génération des exports Word (.docx)

Aucune dépendance réseau, aucune clé API.
