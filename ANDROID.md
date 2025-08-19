# 🤖 Guide Android - Photo to 3D Generator

Guide complet pour convertir l'application web en app Android native et la publier sur Google Play Store.

## 🚀 Méthodes de Conversion

### 1. Apache Cordova (Recommandé)
**Avantages:** Accès aux APIs natives, performance optimisée
**Inconvénients:** Setup plus complexe

### 2. Progressive Web App (PWA)
**Avantages:** Installation immédiate, pas de store nécessaire
**Inconvénients:** Fonctionnalités limitées

### 3. Android WebView Native
**Avantages:** Contrôle total, intégration native
**Inconvénients:** Développement Android requis

## 📱 Méthode 1: Apache Cordova

### Installation des Prérequis

```bash
# Node.js et npm
curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
sudo apt-get install -y nodejs

# Java JDK 8 ou 11
sudo apt install openjdk-11-jdk

# Android Studio
# Téléchargez depuis https://developer.android.com/studio

# Cordova CLI
npm install -g cordova
```

### Variables d'Environnement

```bash
# Ajoutez au ~/.bashrc ou ~/.zshrc
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/tools
export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
export JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64

# Recharger le shell
source ~/.bashrc
```

### Création du Projet Cordova

```bash
# Créer le projet
cordova create PhotoTo3D com.votreapp.phototo3d "Photo to 3D"
cd PhotoTo3D

# Vérifier les prérequis
cordova requirements

# Ajouter la plateforme Android
cordova platform add android

# Lister les plateformes
cordova platform list
```

### Configuration du Projet

#### config.xml Principal
```xml
<?xml version='1.0' encoding='utf-8'?>
<widget id="com.votreapp.phototo3d" version="1.0.0" xmlns="http://www.w3.org/ns/widgets">
    <name>Photo to 3D</name>
    <description>Transformez vos photos en modèles 3D interactifs</description>
    <author email="votre.email@example.com" href="https://votresite.com">
        Votre Nom
    </author>

    <!-- Configuration générale -->
    <content src="index.html" />
    <access origin="*" />
    <allow-intent href="http://*/*" />
    <allow-intent href="https://*/*" />
    <allow-intent href="tel:*" />
    <allow-intent href="sms:*" />
    <allow-intent href="mailto:*" />

    <!-- Préférences -->
    <preference name="DisallowOverscroll" value="true" />
    <preference name="android-minSdkVersion" value="22" />
    <preference name="android-targetSdkVersion" value="33" />
    <preference name="Orientation" value="portrait" />
    <preference name="Fullscreen" value="false" />
    <preference name="KeepRunning" value="true" />
    <preference name="ShowSplashScreenSpinner" value="false" />
    <preference name="SplashScreenDelay" value="3000" />
    <preference name="FadeSplashScreenDuration" value="300" />

    <!-- Configuration Android spécifique -->
    <platform name="android">
        <!-- Permissions -->
        <uses-permission android:name="android.permission.CAMERA" />
        <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
        <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
        <uses-permission android:name="android.permission.INTERNET" />
        <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />

        <!-- Icônes et splash screens -->
        <icon density="ldpi" src="res/android/ldpi.png" />
        <icon density="mdpi" src="res/android/mdpi.png" />
        <icon density="hdpi" src="res/android/hdpi.png" />
        <icon density="xhdpi" src="res/android/xhdpi.png" />
        <icon density="xxhdpi" src="res/android/xxhdpi.png" />
        <icon density="xxxhdpi" src="res/android/xxxhdpi.png" />

        <!-- Splash screens -->
        <splash density="land-ldpi" src="res/android/splash/land-ldpi.png" />
        <splash density="land-mdpi" src="res/android/splash/land-mdpi.png" />
        <splash density="land-hdpi" src="res/android/splash/land-hdpi.png" />
        <splash density="land-xhdpi" src="res/android/splash/land-xhdpi.png" />
        <splash density="port-ldpi" src="res/android/splash/port-ldpi.png" />
        <splash density="port-mdpi" src="res/android/splash/port-mdpi.png" />
        <splash density="port-hdpi" src="res/android/splash/port-hdpi.png" />
        <splash density="port-xhdpi" src="res/android/splash/port-xhdpi.png" />
    </platform>
</widget>
```

### Plugins Cordova Essentiels

```bash
# Plugin caméra
cordova plugin add cordova-plugin-camera

# Plugin fichiers
cordova plugin add cordova-plugin-file

# Plugin permissions Android
cordova plugin add cordova-plugin-android-permissions

# Plugin splash screen
cordova plugin add cordova-plugin-splashscreen

# Plugin device info
cordova plugin add cordova-plugin-device

# Plugin network information
cordova plugin add cordova-plugin-network-information

# Lister les plugins installés
cordova plugin list
```

### Build et Test

```bash
# Copier les fichiers web
rm -rf www/*
cp -r ../photo-to-3d/* www/

# Build pour développement
cordova build android

# Build pour production (release)
cordova build android --release

# Test sur émulateur
cordova emulate android

# Test sur device physique
cordova run android --device

# Logs de debug
adb logcat
```

## 📱 Méthode 2: PWA (Progressive Web App)

### Installation PWA sur Android

1. **Ouvrir dans Chrome**
   ```
   https://votre-username.github.io/photo-to-3d/
   ```

2. **Installer l'application**
   - Menu Chrome (⋮) → "Ajouter à l'écran d'accueil"
   - Ou bannière d'installation automatique
   - L'app s'installe comme une app native

3. **Fonctionnalités PWA**
   - Fonctionne hors ligne (avec service worker)
   - Notifications push (si implémentées)
   - Accès caméra et stockage
   - Interface native

### Optimisations PWA

```javascript
// Service Worker pour cache offline
if ('serviceWorker' in navigator) {
  navigator.serviceWorker.register('/sw.js');
}

// Détection d'installation PWA
let deferredPrompt;
window.addEventListener('beforeinstallprompt', (e) => {
  deferredPrompt = e;
  // Afficher bouton d'installation personnalisé
});
```

## 🏪 Publication Google Play Store

### 1. Création du Compte Développeur

- Inscription: https://play.google.com/console
- Frais d'inscription: 25$ (unique)
- Validation d'identité requise

### 2. Signature de l'APK

```bash
# Générer une clé de signature
keytool -genkey -v -keystore photo-to-3d-key.keystore -alias photo3d -keyalg RSA -keysize 2048 -validity 10000

# Signer l'APK
jarsigner -verbose -sigalg SHA1withRSA -digestalg SHA1 -keystore photo-to-3d-key.keystore app-release-unsigned.apk photo3d

# Optimiser avec zipalign
zipalign -v 4 app-release-unsigned.apk PhotoTo3D-release.apk
```

### 3. Upload sur Play Store

1. **Créer l'application** dans la console
2. **Remplir les informations** :
   - Titre: "Photo to 3D Generator"
   - Description courte et longue
   - Catégorie: "Productivité" ou "Photographie"
   - Screenshots (minimum 2)
   - Icône haute résolution (512x512)

3. **Télécharger l'APK** signé
4. **Configuration des versions**
5. **Publication** (review 1-3 jours)

### 4. Screenshots Requis

```
Format: PNG ou JPG
Tailles minimales:
- Téléphone: 320px minimum
- Tablette 7": 600px minimum  
- Tablette 10": 800px minimum

Recommandé: 1080x1920 (portrait) ou 1920x1080 (paysage)
```

## 🔧 Optimisations Android

### Performance

```javascript
// Optimisations WebView
if (window.cordova) {
    // Désactiver le défilement
    document.addEventListener('touchmove', function (e) {
        e.preventDefault();
    }, { passive: false });

    // Optimiser la réactivité
    document.addEventListener('deviceready', function() {
        // App ready
    });
}
```

### Permissions Runtime (Android 6+)

```javascript
// Demander permission caméra
function requestCameraPermission() {
    const permissions = cordova.plugins.permissions;
    permissions.requestPermission(
        permissions.CAMERA,
        success,
        error
    );
}
```

### Debug et Monitoring

```bash
# Logs en temps réel
adb logcat | grep "CordovaWebView"

# Inspection Chrome DevTools
chrome://inspect/#devices
```

## 🚨 Problèmes Courants

### Build Failures
```bash
# Nettoyer le cache
cordova clean android

# Réinstaller les plugins
cordova plugin remove cordova-plugin-camera
cordova plugin add cordova-plugin-camera
```

### Permissions Refusées
- Vérifier dans config.xml
- Test sur device physique
- Permissions runtime pour Android 6+

### Performance Lente
- Optimiser les images
- Réduire la complexité 3D
- Utiliser le cache approprié

## 📋 Checklist Pre-Publication

- [ ] Tests sur appareils multiples
- [ ] Vérification permissions
- [ ] Screenshots qualité
- [ ] Description Play Store optimisée
- [ ] Politique de confidentialité
- [ ] APK signé et optimisé
- [ ] Version code incrémenté

## 🆘 Support et Resources

- **Documentation Cordova:** https://cordova.apache.org/docs/
- **Play Console Help:** https://support.google.com/googleplay/android-developer/
- **Android Developers:** https://developer.android.com/

---
**🎯 Prêt pour Android ? Suivez ce guide étape par étape !**
