# 📱 Guide d'Installation - Photo to 3D Generator

Ce guide vous accompagne pour installer et utiliser l'application Photo to 3D Generator sur différentes plateformes.

## 🌐 Installation Web (Recommandée)

### GitHub Pages - Hébergement Gratuit

1. **Fork le repository**
   ```bash
   # Visitez https://github.com/votre-username/photo-to-3d
   # Cliquez sur "Fork" en haut à droite
   ```

2. **Activez GitHub Pages**
   - Allez dans Settings → Pages
   - Source: "Deploy from a branch"
   - Branch: "main" / "(root)"
   - Cliquez "Save"

3. **Accédez à votre app**
   ```
   https://votre-username.github.io/photo-to-3d/
   ```

### Serveur Local - Développement

```bash
# Cloner le projet
git clone https://github.com/votre-username/photo-to-3d.git
cd photo-to-3d

# Option 1: Python (recommandé)
python -m http.server 8000

# Option 2: Node.js
npm install -g serve
serve .

# Option 3: NPM script
npm start
```

Ouvrez http://localhost:8000

## 📱 Installation PWA (Progressive Web App)

### Android Chrome
1. Ouvrez l'application dans Chrome
2. Menu (⋮) → "Ajouter à l'écran d'accueil"
3. L'app s'installe comme une app native
4. Lancez depuis l'écran d'accueil

### iOS Safari  
1. Ouvrez l'application dans Safari
2. Bouton Partage → "Sur l'écran d'accueil"
3. Nommez l'app → "Ajouter"

### Desktop (Chrome, Edge)
1. Icône d'installation dans la barre d'URL
2. Cliquez "Installer"
3. L'app s'ouvre dans sa propre fenêtre

## 🤖 Build Android Natif

### Prérequis
- Node.js 14+
- Android Studio
- Java JDK 8+
- Apache Cordova

### Installation Cordova
```bash
# Installation globale
npm install -g cordova

# Créer le projet
cordova create PhotoTo3D com.votreapp.phototo3d "Photo to 3D"
cd PhotoTo3D

# Copier les fichiers web
rm -rf www/*
cp -r ../photo-to-3d/* www/

# Ajouter la plateforme Android
cordova platform add android

# Build pour Android
cordova build android

# Build pour release (production)
cordova build android --release
```

### Configuration Android
Éditez `config.xml` :
```xml
<preference name="Orientation" value="portrait" />
<preference name="Fullscreen" value="false" />
<preference name="DisallowOverscroll" value="true" />

<!-- Permissions caméra -->
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
```

### Test sur émulateur
```bash
# Lancer l'émulateur
cordova emulate android

# Test sur device physique
cordova run android --device
```

## 🚀 Autres Plateformes d'Hébergement

### Netlify (Recommandé pour production)
1. Connectez votre repo GitHub à Netlify
2. Build settings: aucune (site statique)
3. Deploy automatique à chaque push
4. URL personnalisée disponible

### Vercel
1. Importez depuis GitHub
2. Déploiement automatique
3. Performance optimisée
4. Analytics inclus

### Firebase Hosting
```bash
npm install -g firebase-tools
firebase login
firebase init hosting
firebase deploy
```

## 🔧 Configuration HTTPS

**Important:** L'accès caméra nécessite HTTPS

### Développement Local avec HTTPS
```bash
# Option 1: mkcert (recommandé)
brew install mkcert  # ou apt/choco install
mkcert -install
mkcert localhost 127.0.0.1 ::1
python -m http.server 8000 --bind 127.0.0.1 --directory . --cgi

# Option 2: serve avec SSL
serve . --ssl-cert cert.pem --ssl-key key.pem
```

### GitHub Pages
- HTTPS automatique pour tous les domaines *.github.io
- Certificat SSL géré automatiquement

## ⚠️ Dépannage

### Erreur d'accès caméra
- **Cause:** HTTP au lieu de HTTPS
- **Solution:** Utilisez HTTPS ou localhost

### App ne s'installe pas (PWA)
- **Cause:** Manifest.json introuvable
- **Solution:** Vérifiez que manifest.json est accessible

### Build Android échoue
- **Cause:** Versions Java/Android SDK
- **Solution:** Vérifiez les versions dans `cordova requirements`

### Performance lente
- **Cause:** Modèles 3D complexes
- **Solution:** Réduisez la résolution des images d'entrée

## 📊 Métriques de Performance

### Temps de chargement cibles:
- **First Contentful Paint:** < 2s
- **Largest Contentful Paint:** < 4s  
- **Time to Interactive:** < 5s

### Optimisations incluses:
- ✅ Compression des assets
- ✅ Lazy loading des scripts
- ✅ Service Worker pour cache
- ✅ Image optimization
- ✅ Code minification

## 🆘 Support

Besoin d'aide ? 
- 📖 [Documentation complète](../README.md)
- 🐛 [Signaler un bug](https://github.com/votre-username/photo-to-3d/issues)
- 💬 [Discussions](https://github.com/votre-username/photo-to-3d/discussions)

---
**✨ Installation réussie ? N'oubliez pas de ⭐ le projet !**
