# Photo to 3D Model Generator 📱🎨

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![PWA Ready](https://img.shields.io/badge/PWA-Ready-brightgreen.svg)](https://developer.mozilla.org/en-US/docs/Web/Progressive_web_apps)
[![Mobile Optimized](https://img.shields.io/badge/Mobile-Optimized-blue.svg)](https://web.dev/mobile-friendly/)

**Transformez vos photos en modèles 3D interactifs en quelques clics !**

Une application web progressive (PWA) moderne qui utilise des algorithmes de photogrammétrie pour générer des modèles 3D à partir de photos simples. Optimisée pour smartphone et prête pour conversion en application Android native.

## ✨ Fonctionnalités

🔸 **Upload facile** - Caméra ou galerie  
🔸 **Reconstruction 3D** - Algorithmes avancés  
🔸 **Visualiseur interactif** - Contrôles tactiles fluides  
🔸 **Export multi-format** - STL, OBJ, PLY  
🔸 **Interface mobile** - Design responsive  
🔸 **PWA Ready** - Installation native  
🔸 **Compatible Android** - Via Cordova/PhoneGap  

## 🚀 Démo en Direct

**🌐 [Essayez l'application](https://votre-username.github.io/photo-to-3d/)**

## 📱 Captures d'Écran

| Upload | Traitement | Visualisation 3D | Export |
|--------|------------|------------------|--------|
| ![Upload](docs/screenshots/upload.png) | ![Process](docs/screenshots/process.png) | ![3D](docs/screenshots/3d-view.png) | ![Export](docs/screenshots/export.png) |

## 🛠️ Installation Rapide

### Option 1: GitHub Pages (Recommandé)
1. **Fork** ce repository
2. Activez **GitHub Pages** dans Settings
3. Votre app sera disponible sur `https://votre-username.github.io/photo-to-3d/`

### Option 2: Local Development
```bash
# Cloner le projet
git clone https://github.com/votre-username/photo-to-3d.git
cd photo-to-3d

# Installer les dépendances (optionnel)
npm install

# Lancer un serveur local
npm start
# ou
python -m http.server 8000
# ou
npx serve .
```

Ouvrez http://localhost:8000 dans votre navigateur

## 📋 Prérequis

- **Navigateur moderne** (Chrome 80+, Firefox 75+, Safari 14+)
- **HTTPS requis** pour l'accès caméra (auto avec GitHub Pages)
- **JavaScript activé**

## 🔧 Technologies Utilisées

### Frontend
- **HTML5** - Structure sémantique
- **CSS3** - Animations et responsive design  
- **JavaScript ES6+** - Logique métier
- **Three.js** - Rendu 3D WebGL
- **Canvas API** - Traitement d'images

### PWA & Performance  
- **Service Worker** - Cache et offline
- **Web App Manifest** - Installation native
- **Lazy Loading** - Optimisation ressources

### Mobile & Android
- **Apache Cordova** - Conversion native
- **Touch Events** - Contrôles tactiles
- **Device APIs** - Caméra et stockage

## 📖 Documentation

- 📱 [**Installation Mobile**](docs/INSTALLATION.md)
- 🤖 [**Build Android**](docs/ANDROID.md)  
- 🚀 [**Guide Déploiement**](docs/DEPLOYMENT.md)
- 🔧 [**API Reference**](docs/API.md)

## 🏗️ Conversion Android

### Méthode 1: Apache Cordova
```bash
# Installation
npm install -g cordova
cordova create PhotoTo3D com.votreapp.phototo3d "Photo to 3D"
cd PhotoTo3D

# Copier les fichiers web
cp -r ../photo-to-3d/* www/

# Build Android
cordova platform add android
cordova build android
```

### Méthode 2: PWA Installation
L'application est installable directement depuis Chrome sur Android :
1. Ouvrez l'app dans Chrome
2. Menu → "Ajouter à l'écran d'accueil"
3. L'app s'installe comme une app native !

## 🌐 Hébergement

### GitHub Pages (Gratuit)
- Activez dans Settings → Pages
- Source: Deploy from branch → main
- URL: `https://username.github.io/repository-name/`

### Netlify (Recommandé)
- Connectez votre repo GitHub
- Deploy automatique à chaque push
- HTTPS gratuit + CDN mondial

### Vercel
- Import du projet GitHub
- Déploiement instantané
- Optimisations automatiques

## 🤝 Contribution

Les contributions sont les bienvenues ! 

1. **Fork** le projet
2. Créez votre branche (`git checkout -b feature/amazing-feature`)
3. Commit vos changements (`git commit -m 'Add amazing feature'`)
4. Push vers la branche (`git push origin feature/amazing-feature`)
5. Ouvrez une **Pull Request**

## 🐛 Signaler un Bug

Ouvrez une [issue](https://github.com/votre-username/photo-to-3d/issues) avec :
- Description détaillée
- Étapes pour reproduire
- Navigateur/OS utilisé
- Captures d'écran si possible

## 📄 Licence

Distribué sous licence MIT. Voir `LICENSE` pour plus d'informations.

## 🙏 Remerciements

- [Three.js](https://threejs.org/) - Bibliothèque 3D WebGL
- [MDN Web Docs](https://developer.mozilla.org/) - Documentation web
- [Progressive Web Apps](https://web.dev/progressive-web-apps/) - Guides PWA

## 📊 Statistiques

![GitHub stars](https://img.shields.io/github/stars/votre-username/photo-to-3d)
![GitHub forks](https://img.shields.io/github/forks/votre-username/photo-to-3d)
![GitHub issues](https://img.shields.io/github/issues/votre-username/photo-to-3d)

---

**⭐ N'oubliez pas de mettre une étoile si ce projet vous a aidé !**

Créé avec ❤️ par [Votre Nom](https://github.com/votre-username)
