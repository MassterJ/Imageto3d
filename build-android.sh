#!/bin/bash

# 🤖 Script de Build Android - Photo to 3D Generator
# Usage: ./build-scripts/build-android.sh

set -e  # Arrêter en cas d'erreur

echo "🚀 Début du build Android pour Photo to 3D Generator..."

# Configuration
PROJECT_NAME="PhotoTo3D"
PACKAGE_ID="com.votreapp.phototo3d"
APP_NAME="Photo to 3D"
BUILD_DIR="./android-build"

# Couleurs pour les logs
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Fonctions utilitaires
log_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

log_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

log_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

log_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Vérifications des prérequis
check_requirements() {
    log_info "Vérification des prérequis..."

    # Vérifier Node.js
    if ! command -v node &> /dev/null; then
        log_error "Node.js n'est pas installé"
        exit 1
    fi

    # Vérifier Cordova
    if ! command -v cordova &> /dev/null; then
        log_error "Cordova n'est pas installé. Installez avec: npm install -g cordova"
        exit 1
    fi

    # Vérifier Android SDK
    if [ -z "$ANDROID_HOME" ]; then
        log_error "ANDROID_HOME n'est pas défini"
        log_info "Ajoutez à votre ~/.bashrc: export ANDROID_HOME=\$HOME/Android/Sdk"
        exit 1
    fi

    # Vérifier Java
    if ! command -v java &> /dev/null; then
        log_error "Java n'est pas installé"
        exit 1
    fi

    log_success "Tous les prérequis sont satisfaits"
}

# Créer le projet Cordova
create_cordova_project() {
    log_info "Création du projet Cordova..."

    # Nettoyer le dossier existant
    if [ -d "$BUILD_DIR" ]; then
        log_warning "Suppression du build existant..."
        rm -rf "$BUILD_DIR"
    fi

    # Créer le projet
    cordova create "$BUILD_DIR" "$PACKAGE_ID" "$APP_NAME"
    cd "$BUILD_DIR"

    # Ajouter la plateforme Android
    cordova platform add android

    log_success "Projet Cordova créé"
}

# Copier les fichiers web
copy_web_files() {
    log_info "Copie des fichiers web..."

    # Vider le dossier www
    rm -rf www/*

    # Copier tous les fichiers de l'application web
    cp -r ../*.html www/ 2>/dev/null || true
    cp -r ../*.css www/ 2>/dev/null || true
    cp -r ../*.js www/ 2>/dev/null || true
    cp -r ../manifest.json www/ 2>/dev/null || true
    cp -r ../assets www/ 2>/dev/null || true
    cp -r ../css www/ 2>/dev/null || true
    cp -r ../js www/ 2>/dev/null || true

    log_success "Fichiers web copiés"
}

# Configurer les plugins
install_plugins() {
    log_info "Installation des plugins Cordova..."

    # Plugins essentiels
    cordova plugin add cordova-plugin-camera
    cordova plugin add cordova-plugin-file
    cordova plugin add cordova-plugin-android-permissions
    cordova plugin add cordova-plugin-splashscreen
    cordova plugin add cordova-plugin-device
    cordova plugin add cordova-plugin-network-information
    cordova plugin add cordova-plugin-whitelist

    log_success "Plugins installés"
}

# Configurer config.xml
configure_project() {
    log_info "Configuration du projet..."

    # Backup du config.xml original
    cp config.xml config.xml.backup

    # Créer le nouveau config.xml
    cat > config.xml << EOF
<?xml version='1.0' encoding='utf-8'?>
<widget id="$PACKAGE_ID" version="1.0.0" xmlns="http://www.w3.org/ns/widgets">
    <name>$APP_NAME</name>
    <description>Transformez vos photos en modèles 3D interactifs</description>
    <author email="votre.email@example.com" href="https://github.com/votre-username">
        Votre Nom
    </author>

    <content src="index.html" />
    <access origin="*" />
    <allow-intent href="http://*/*" />
    <allow-intent href="https://*/*" />

    <preference name="DisallowOverscroll" value="true" />
    <preference name="android-minSdkVersion" value="22" />
    <preference name="android-targetSdkVersion" value="33" />
    <preference name="Orientation" value="portrait" />
    <preference name="Fullscreen" value="false" />

    <platform name="android">
        <uses-permission android:name="android.permission.CAMERA" />
        <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
        <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
        <uses-permission android:name="android.permission.INTERNET" />
        <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
    </platform>
</widget>
EOF

    log_success "Projet configuré"
}

# Build l'application
build_app() {
    log_info "Build de l'application Android..."

    # Build debug
    log_info "Build version debug..."
    cordova build android

    # Build release si demandé
    if [ "$1" == "--release" ]; then
        log_info "Build version release..."
        cordova build android --release

        log_warning "N'oubliez pas de signer l'APK pour la production !"
        log_info "Commandes de signature :"
        echo "keytool -genkey -v -keystore photo3d-key.keystore -alias photo3d -keyalg RSA -keysize 2048 -validity 10000"
        echo "jarsigner -verbose -sigalg SHA1withRSA -digestalg SHA1 -keystore photo3d-key.keystore platforms/android/app/build/outputs/apk/release/app-release-unsigned.apk photo3d"
        echo "zipalign -v 4 platforms/android/app/build/outputs/apk/release/app-release-unsigned.apk PhotoTo3D-release.apk"
    fi

    log_success "Build terminé !"
}

# Afficher les résultats
show_results() {
    log_info "📱 Résultats du build :"

    # Localiser les APKs
    DEBUG_APK="platforms/android/app/build/outputs/apk/debug/app-debug.apk"
    RELEASE_APK="platforms/android/app/build/outputs/apk/release/app-release-unsigned.apk"

    if [ -f "$DEBUG_APK" ]; then
        log_success "APK Debug: $DEBUG_APK"
        ls -lh "$DEBUG_APK"
    fi

    if [ -f "$RELEASE_APK" ]; then
        log_success "APK Release: $RELEASE_APK"
        ls -lh "$RELEASE_APK"
        log_warning "⚠️  APK Release non signé - signez avant distribution"
    fi

    echo ""
    log_info "📋 Prochaines étapes :"
    echo "1. Testez l'APK sur un appareil ou émulateur"
    echo "2. Pour production : signez l'APK release"
    echo "3. Upload sur Google Play Store"
    echo ""
    log_info "🔧 Commandes utiles :"
    echo "• Installer sur device: adb install $DEBUG_APK"
    echo "• Voir les logs: adb logcat"
    echo "• Lancer émulateur: cordova emulate android"
}

# Fonction d'aide
show_help() {
    echo "🤖 Script de Build Android - Photo to 3D Generator"
    echo ""
    echo "Usage:"
    echo "  $0                 Build debug"
    echo "  $0 --release      Build release (production)"
    echo "  $0 --help         Afficher cette aide"
    echo ""
    echo "Prérequis:"
    echo "• Node.js et npm installés"
    echo "• Cordova CLI: npm install -g cordova"
    echo "• Android Studio avec SDK"
    echo "• Java JDK 8 ou 11"
    echo "• Variables d'environnement ANDROID_HOME et JAVA_HOME"
}

# Script principal
main() {
    case "$1" in
        --help|-h)
            show_help
            exit 0
            ;;
        *)
            check_requirements
            create_cordova_project
            copy_web_files
            install_plugins
            configure_project
            build_app "$1"
            show_results
            ;;
    esac
}

# Exécuter le script principal
main "$@"

log_success "🎉 Build Android terminé avec succès !"
