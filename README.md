# 📚 README - SESAME DApp

## 🔎 Aperçu du projet
Cette application web **SESAME** est une *Decentralized Application* (DApp) qui permet aux utilisateurs d’ajouter, de voter et de visualiser des **datasets** certifiés sur une blockchain locale. Elle utilise **MetaMask** comme portefeuille, **Ganache** comme réseau Ethereum local et le framework **Ethers.js** pour interagir avec le contrat intelligent.

---

## 🛠️ Stack technique
- **HTML** – structure de la page (déjà fournie dans `index.html`).
- **Tailwind CSS** – rapidité de styling, déjà chargé via CDN.
- **Ethers.js** – communication avec le contrat via le provider MetaMask.
- **MetaMask** – wallet et injection du provider web.
- **Ganache** – blockchain locale (RPC : `http://127.0.0.1:7545`, Chain ID 1337).
- **Contrat Solidity** – adresse `0x315dF44C2E62940C119B787317bd949e1f944CCf` (déployé sur Ganache).

---

## 🚀 Démarrage rapide
1. **Installer les pré‑requis**
   - Node .js (v18+ recommandé) – uniquement pour exécuter des scripts de déploiement si vous avez le code du contrat.
   - **Ganache** – lancez l’interface GUI ou exécutez `ganache-cli`.
   - **MetaMask** – extension Chrome/Firefox, configurez‑la pour se connecter au réseau Ganache (Chain ID 1337).

2. **Configurer le réseau Ganache**
   ```bash
   # Si vous utilisez l’interface GUI, assurez‑vous que le serveur RPC tourne sur http://127.0.0.1:7545
   # Sinon, démarrez via CLI :
   ganache-cli -p 7545 -i 1337
   ```

3. **Déployer le contrat** (si ce n’est pas déjà fait)
   ```bash
   # Exemple avec Hardhat (ou Truffle). Adaptez le chemin du fichier Solidity.
   npx hardhat run scripts/deploy.js --network localhost
   ```
   - Copiez l’adresse du contrat déployé et remplacez‑la dans `index.html` (ligne 153).

4. **Ouvrir l’application**
   - Ouvrez `index.html` dans votre navigateur (favorisez Chrome pour la meilleure compatibilité MetaMask).
   - Cliquez sur **"Connecter MetaMask"**. MetaMask vous demandera d’approuver la connexion.
   - Si le réseau n’est pas Ganache, l’application tentera automatiquement de le changer ou de l’ajouter.

---

## 📋 Fonctionnalités principales
| Fonction | Description |
|----------|-------------|
| **Connexion** | Utilise MetaMask pour obtenir l’adresse de l’utilisateur et le signer. |
| **Affichage du solde** | Récupère le nombre de tokens (`tokenBalances`) du contrat et l’affiche. |
| **Ajout de dataset** | Formulaire permettant de soumettre `name` et `description` au contrat via `addDataset`. |
| **Liste des datasets** | Charge tous les datasets (`getDatasetsCount`, `datasets(i)`) et affiche les détails, le créateur et la moyenne des votes. |
| **Vote** | Vote avec une note de 1 à 5 via `vote(id, rating)`. Empêche le double vote grâce à `hasVoted`. |
| **Statistiques** | montre le nombre de datasets ajoutés et le nombre de votes effectués par l’utilisateur connecté. |
| **Toast notifications** | Feedback visuel pour chaque action (succès, erreur, info). |

---

## 🔧 Débogage / FAQ
- **MetaMask ne se connecte pas** : assurez‑vous que l’extension est activée et que le site n’est pas bloqué.
- **Erreur de réseau** : l’application essaie d’ajouter le réseau Ganache si absent. Vérifiez que le RPC `http://127.0.0.1:7545` est accessible.
- **Aucun dataset affiché** : le contrat n’a peut‑être aucun dataset. Utilisez le formulaire d’ajout.
- **Transaction rejetée** : assurez‑vous que vous avez suffisamment d’Ether (Ganache fournit 100 ETH par défaut à chaque compte).

---

## 📂 Structure du répertoire
```
📦 tp3
├─ 📄 index.html      ← Application web (déjà fournie)
├─ 📄 README.md       ← Vous êtes ici !
├─ 📁 contracts/      ← (optionnel) code Solidity du contrat
├─ 📁 migrations/     ← (optionnel) scripts de déploiement Hardhat/Truffle
└─ 📁 output.mp4      ← Exemple de démonstration (vidéo)
```

---

## 🎨 Design & esthétique
Le projet utilise **Tailwind CSS** et un thème sombre avec des effets de *glassmorphism* (classe `glass`). Les couleurs sont basées sur les teintes bleu‑indigo (#3b82f6 / #1d4ed8) et des nuances de gris sombre pour un rendu premium.

---

## 🧭 Prochaines améliorations (suggestions)
- Ajouter une **détection responsive** pour mobiles.
- Intégrer **IPFS** pour stocker les descriptions de dataset hors‑chaine.
- Implémenter des **tests unitaires** du contrat (Hardhat + Chai).
- Créer un **déploiement automatisé** avec CI/CD (GitHub Actions).

---

> **Bonne chance** ! Vous avez maintenant toutes les informations nécessaires pour lancer et explorer la DApp SESAME.
