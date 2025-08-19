# 🔧 API Documentation - Photo to 3D Generator

Documentation technique complète de l'application Photo to 3D Generator.

## 📋 Architecture de l'Application

### Structure des Fichiers
```
photo-to-3d/
├── index.html              # Page principale
├── manifest.json          # Configuration PWA
├── package.json           # Dépendances npm
├── assets/               # Ressources statiques
│   ├── icons/           # Icônes PWA
│   ├── examples/        # Images d'exemple
│   └── textures/        # Textures 3D
├── css/                 # Styles CSS
├── js/                  # Scripts JavaScript
├── docs/                # Documentation
└── build-scripts/       # Scripts de build
```

## 🔌 APIs JavaScript

### Core Application API

#### PhotoTo3D (Classe Principale)
```javascript
class PhotoTo3D {
    constructor(containerId)

    // Méthodes publiques
    init()                          // Initialiser l'application
    loadImage(file)                 // Charger une image
    processImage()                  // Traiter l'image pour la 3D
    generateMesh()                  // Générer le modèle 3D
    export(format)                  // Exporter le modèle (STL, OBJ)
    destroy()                       // Nettoyer les ressources

    // Events
    on(event, callback)             // Écouter les événements
    off(event, callback)            // Retirer un listener
    emit(event, data)               // Émettre un événement
}
```

#### Exemple d'utilisation
```javascript
// Initialisation
const app = new PhotoTo3D('app-container');
await app.init();

// Gestion des événements
app.on('imageLoaded', (data) => {
    console.log('Image chargée:', data);
});

app.on('processingComplete', (mesh) => {
    console.log('Modèle 3D généré:', mesh);
});

// Charger et traiter une image
const file = document.getElementById('fileInput').files[0];
await app.loadImage(file);
await app.processImage();
```

### Image Processing API

#### ImageProcessor
```javascript
class ImageProcessor {
    static analyzeImage(imageData)     // Analyser une image
    static detectEdges(imageData)      // Détecter les contours
    static generateDepthMap(imageData) // Créer une carte de profondeur
    static extractContours(imageData)  // Extraire les contours
}
```

#### Exemple d'utilisation
```javascript
// Analyser une image
const canvas = document.getElementById('imageCanvas');
const ctx = canvas.getContext('2d');
const imageData = ctx.getImageData(0, 0, canvas.width, canvas.height);

const analysis = ImageProcessor.analyzeImage(imageData);
console.log('Analyse:', analysis);
// Output: { width: 800, height: 600, brightness: 0.7, contrast: 0.5 }

const edges = ImageProcessor.detectEdges(imageData);
const depthMap = ImageProcessor.generateDepthMap(imageData);
```

### 3D Engine API

#### ThreeDEngine
```javascript
class ThreeDEngine {
    constructor(containerId)

    // Gestion de la scène
    createScene()                   // Créer la scène 3D
    addMesh(geometry, material)     // Ajouter un mesh
    removeMesh(mesh)               // Retirer un mesh

    // Contrôles caméra
    setupCamera(position)           // Configurer la caméra
    enableControls()               // Activer les contrôles

    // Rendu
    render()                       // Rendre la scène
    animate()                      // Boucle d'animation

    // Export
    exportSTL(mesh)                // Exporter en STL
    exportOBJ(mesh)                // Exporter en OBJ
}
```

### Mesh Generator API

#### MeshGenerator
```javascript
class MeshGenerator {
    static fromDepthMap(depthMap, options)  // Créer mesh depuis depth map
    static fromContours(contours, options)  // Créer mesh depuis contours
    static optimize(mesh)                   // Optimiser le mesh
    static smoothing(mesh, iterations)      // Lissage du mesh
}
```

#### Options de génération
```javascript
const options = {
    width: 100,           // Largeur du mesh
    height: 100,          // Hauteur du mesh
    depth: 20,            // Profondeur maximale
    segments: 50,         // Nombre de segments
    smoothing: true,      // Activer le lissage
    optimization: true    // Activer l'optimisation
};

const mesh = MeshGenerator.fromDepthMap(depthMap, options);
```

## 🌐 Web APIs Utilisées

### Camera API
```javascript
// Accès à la caméra
const constraints = {
    video: {
        width: { ideal: 1280 },
        height: { ideal: 720 },
        facingMode: 'environment'  // Caméra arrière
    }
};

navigator.mediaDevices.getUserMedia(constraints)
    .then(stream => {
        videoElement.srcObject = stream;
    });
```

### File API
```javascript
// Lecture de fichiers
const input = document.getElementById('fileInput');
input.addEventListener('change', (e) => {
    const file = e.target.files[0];
    const reader = new FileReader();

    reader.onload = (event) => {
        const imageData = event.target.result;
        // Traiter l'image
    };

    reader.readAsDataURL(file);
});
```

### Canvas API
```javascript
// Manipulation d'images
const canvas = document.createElement('canvas');
const ctx = canvas.getContext('2d');

// Dessiner une image
ctx.drawImage(image, 0, 0);

// Obtenir les données de pixels
const imageData = ctx.getImageData(0, 0, canvas.width, canvas.height);
const pixels = imageData.data;  // Array RGBA
```

### WebGL API (Three.js)
```javascript
// Configuration WebGL via Three.js
const renderer = new THREE.WebGLRenderer({
    antialias: true,
    alpha: true
});

renderer.setSize(window.innerWidth, window.innerHeight);
renderer.setPixelRatio(window.devicePixelRatio);
```

## 📱 PWA APIs

### Service Worker API
```javascript
// Enregistrement du Service Worker
if ('serviceWorker' in navigator) {
    navigator.serviceWorker.register('/sw.js')
        .then(registration => {
            console.log('SW registered:', registration);
        });
}
```

### Installation PWA
```javascript
// Gestion de l'installation PWA
let deferredPrompt;

window.addEventListener('beforeinstallprompt', (e) => {
    e.preventDefault();
    deferredPrompt = e;

    // Afficher bouton d'installation
    showInstallButton();
});

function installApp() {
    if (deferredPrompt) {
        deferredPrompt.prompt();
        deferredPrompt.userChoice.then((choice) => {
            console.log('User choice:', choice.outcome);
            deferredPrompt = null;
        });
    }
}
```

## 🔧 Configuration et Paramètres

### Configuration de l'Application
```javascript
const config = {
    // Paramètres de traitement d'image
    imageProcessing: {
        maxWidth: 1024,
        maxHeight: 1024,
        quality: 0.8,
        edgeThreshold: 0.3
    },

    // Paramètres 3D
    rendering: {
        antialias: true,
        shadows: true,
        fog: false,
        maxPolygons: 50000
    },

    // Paramètres de performance
    performance: {
        maxFileSize: 10 * 1024 * 1024,  // 10MB
        processingTimeout: 30000,        // 30 secondes
        enableWebGL2: true
    }
};
```

### Gestion d'Erreurs
```javascript
class Photo3DError extends Error {
    constructor(message, code, details = {}) {
        super(message);
        this.name = 'Photo3DError';
        this.code = code;
        this.details = details;
    }
}

// Codes d'erreur
const ERROR_CODES = {
    IMAGE_LOAD_FAILED: 'IMAGE_LOAD_FAILED',
    PROCESSING_TIMEOUT: 'PROCESSING_TIMEOUT',
    WEBGL_NOT_SUPPORTED: 'WEBGL_NOT_SUPPORTED',
    CAMERA_ACCESS_DENIED: 'CAMERA_ACCESS_DENIED',
    FILE_TOO_LARGE: 'FILE_TOO_LARGE'
};
```

## 🎯 Events API

### Événements Personnalisés
```javascript
// Événements disponibles
const EVENTS = {
    // Application
    INIT_COMPLETE: 'init:complete',
    INIT_ERROR: 'init:error',

    // Image
    IMAGE_LOADED: 'image:loaded',
    IMAGE_PROCESSED: 'image:processed',

    // 3D Processing
    MESH_GENERATED: 'mesh:generated',
    MESH_OPTIMIZED: 'mesh:optimized',

    // Export
    EXPORT_STARTED: 'export:started',
    EXPORT_COMPLETE: 'export:complete',
    EXPORT_ERROR: 'export:error',

    // UI
    UI_READY: 'ui:ready',
    CAMERA_ENABLED: 'camera:enabled'
};

// Utilisation
app.on(EVENTS.MESH_GENERATED, (data) => {
    console.log('Mesh généré:', data.mesh);
    console.log('Statistiques:', data.stats);
});
```

## 📊 Performance API

### Métriques de Performance
```javascript
class PerformanceMonitor {
    static startTimer(name)         // Démarrer un timer
    static endTimer(name)           // Arrêter et mesurer
    static getMetrics()             // Obtenir toutes les métriques
    static clearMetrics()           // Nettoyer les métriques
}

// Exemple d'utilisation
PerformanceMonitor.startTimer('imageProcessing');
await processImage();
PerformanceMonitor.endTimer('imageProcessing');

const metrics = PerformanceMonitor.getMetrics();
console.log('Temps de traitement:', metrics.imageProcessing, 'ms');
```

## 🔐 Security API

### Validation des Données
```javascript
class Validator {
    static isValidImageFile(file)       // Valider un fichier image
    static isValidImageSize(size)       // Valider la taille
    static sanitizeFileName(name)       // Nettoyer nom de fichier
}

// Exemple
if (!Validator.isValidImageFile(file)) {
    throw new Photo3DError('Format de fichier non supporté', 'INVALID_FILE_FORMAT');
}
```

## 📚 Utilisation Avancée

### Pipeline de Traitement Complet
```javascript
async function processPhotoTo3D(imageFile) {
    try {
        // 1. Validation
        Validator.isValidImageFile(imageFile);

        // 2. Chargement
        const app = new PhotoTo3D('container');
        await app.init();

        // 3. Traitement
        PerformanceMonitor.startTimer('fullProcess');

        await app.loadImage(imageFile);
        const processed = await app.processImage();
        const mesh = await app.generateMesh();

        PerformanceMonitor.endTimer('fullProcess');

        // 4. Export
        const stlData = app.export('stl');

        return {
            mesh,
            stlData,
            metrics: PerformanceMonitor.getMetrics()
        };

    } catch (error) {
        console.error('Erreur de traitement:', error);
        throw error;
    }
}
```

## 🆘 Dépannage

### Problèmes Courants

**WebGL non supporté**
```javascript
if (!window.WebGLRenderingContext) {
    throw new Photo3DError('WebGL requis', 'WEBGL_NOT_SUPPORTED');
}
```

**Mémoire insuffisante**
```javascript
// Surveillance de la mémoire
if (performance.memory && performance.memory.usedJSHeapSize > 100 * 1024 * 1024) {
    console.warn('Utilisation mémoire élevée');
}
```

---
**📋 Cette documentation est générée automatiquement et mise à jour régulièrement.**
