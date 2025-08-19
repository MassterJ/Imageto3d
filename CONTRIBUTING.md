# 🤝 Guide de Contribution - Photo to 3D

Merci de votre intérêt pour contribuer au projet Photo to 3D ! Ce guide vous explique comment contribuer de manière efficace.

## 📋 Table des matières

- [Code de conduite](#code-de-conduite)
- [Comment contribuer](#comment-contribuer)
- [Types de contributions](#types-de-contributions)
- [Configuration développement](#configuration-développement)
- [Standards de code](#standards-de-code)
- [Process de soumission](#process-de-soumission)

## Code de conduite

En participant à ce projet, vous acceptez de respecter notre [Code de Conduite](CODE_OF_CONDUCT.md).

**Principe fondamental :** Soyez respectueux, inclusif et constructif dans toutes vos interactions.

## Comment contribuer

### 🐛 Signaler un bug

1. **Vérifiez** qu'il n'existe pas déjà une issue similaire
2. **Créez une nouvelle issue** avec le template "Bug Report"
3. **Incluez** :
   - Description détaillée du problème
   - Étapes pour reproduire
   - Environnement (OS, navigateur, version)
   - Screenshots si applicable

### 💡 Suggérer une fonctionnalité

1. **Ouvrez une issue** avec le template "Feature Request"
2. **Décrivez** clairement :
   - Le problème que cela résoudrait
   - La solution proposée
   - Les alternatives considérées

### 🔧 Contribuer au code

1. **Forkez** le repository
2. **Créez une branche** pour votre fonctionnalité
3. **Développez** en suivant nos standards
4. **Testez** vos modifications
5. **Soumettez** une Pull Request

## Types de contributions

### 🎯 Contributions prioritaires

- **Algorithmes 3D** : Amélioration de la reconstruction
- **Performance** : Optimisations mobile et desktop
- **UI/UX** : Interface utilisateur et expérience
- **Documentation** : Guides et tutoriels
- **Tests** : Couverture de tests et qualité
- **Accessibilité** : Support des technologies d'assistance

### 🌍 Internationalisation

- Traductions dans d'autres langues
- Support RTL (Right-to-Left)
- Adaptation culturelle

### 📱 Support plateforme

- Optimisations iOS
- Support navigateurs supplémentaires
- Fonctionnalités desktop natives

## Configuration développement

### Prérequis

```bash
# Versions requises
node --version    # >= 16.0.0
npm --version     # >= 8.0.0
git --version     # >= 2.0.0
```

### Installation

```bash
# 1. Fork et clone
git clone https://github.com/VOTRE_USERNAME/photo-to-3d.git
cd photo-to-3d

# 2. Installer les dépendances
npm install

# 3. Lancer en mode développement
npm run dev

# 4. Ouvrir http://localhost:8000
```

### Structure du projet

```
photo-to-3d/
├── index.html              # Page principale
├── css/                    # Styles CSS
│   ├── style.css          # Styles principaux
│   └── responsive.css     # Styles responsifs
├── js/                     # JavaScript
│   ├── main.js            # Logique principale
│   ├── 3d-engine.js       # Moteur 3D
│   └── utils.js           # Utilitaires
├── assets/                 # Ressources
│   ├── icons/             # Icônes de l'app
│   └── examples/          # Images d'exemple
├── docs/                   # Documentation
└── tests/                  # Tests unitaires
```

## Standards de code

### JavaScript

```javascript
// ✅ Bon style
const processImage = async (imageData) => {
    try {
        const result = await analyzeImage(imageData);
        return result;
    } catch (error) {
        console.error('Erreur traitement:', error);
        throw error;
    }
};

// ❌ Éviter
function processImage(imageData) {
    // Code sans gestion d'erreur
    return analyzeImage(imageData);
}
```

### CSS

```css
/* ✅ Bon style - Utiliser les variables CSS */
:root {
    --primary-color: #1a1a2e;
    --accent-color: #16213e;
}

.button {
    background-color: var(--primary-color);
    transition: all 0.3s ease;
}

/* ❌ Éviter - Valeurs codées en dur */
.button {
    background-color: #1a1a2e;
}
```

### Conventions de nommage

- **Variables**: `camelCase` (`imageData`, `meshResolution`)
- **Fonctions**: `camelCase` (`processImage`, `generateMesh`)
- **Classes**: `PascalCase` (`ImageProcessor`, `Scene3D`)
- **Constantes**: `UPPER_SNAKE_CASE` (`MAX_FILE_SIZE`)
- **CSS classes**: `kebab-case` (`upload-button`, `progress-bar`)

### Commentaires et documentation

```javascript
/**
 * Traite une image pour générer un modèle 3D
 * @param {ImageData} imageData - Données de l'image à traiter
 * @param {Object} options - Options de traitement
 * @param {string} options.algorithm - Algorithme à utiliser ('photogrammetry', 'depth')
 * @param {number} options.quality - Qualité de 0 à 1
 * @returns {Promise<Model3D>} Le modèle 3D généré
 */
const processImage = async (imageData, options = {}) => {
    // Implementation...
};
```

### Tests

```javascript
// tests/image-processor.test.js
import { describe, it, expect } from '@jest/globals';
import { ImageProcessor } from '../js/image-processor.js';

describe('ImageProcessor', () => {
    it('should process valid image data', async () => {
        const mockImageData = createMockImageData();
        const result = await ImageProcessor.process(mockImageData);

        expect(result).toBeDefined();
        expect(result.vertices).toHaveLength.greaterThan(0);
    });
});
```

## Process de soumission

### 1. Préparation

```bash
# Créer une branche pour votre fonctionnalité
git checkout -b feature/nouvelle-fonctionnalite

# Ou pour un bugfix
git checkout -b fix/correction-bug
```

### 2. Développement

```bash
# Développer en petits commits atomiques
git add .
git commit -m "feat: ajouter algorithme de détection des contours"

# Messages de commit conventionnels
# feat: nouvelle fonctionnalité
# fix: correction de bug
# docs: mise à jour documentation
# style: formatage, no code change
# refactor: refactoring du code
# test: ajout/modification de tests
# chore: maintenance
```

### 3. Tests avant soumission

```bash
# Tests unitaires
npm test

# Linting
npm run lint

# Tests de build
npm run build

# Tests cross-browser (optionnel)
npm run test:cross-browser
```

### 4. Pull Request

#### Template de PR

```markdown
## 📝 Description
Description claire des modifications apportées.

## 🔄 Type de changement
- [ ] Bug fix
- [ ] Nouvelle fonctionnalité
- [ ] Breaking change
- [ ] Documentation

## ✅ Checklist
- [ ] Code testé localement
- [ ] Tests unitaires ajoutés/mis à jour
- [ ] Documentation mise à jour
- [ ] Changements compatibles avec les navigateurs supportés

## 📱 Tests mobile
- [ ] Testé sur Android
- [ ] Testé sur iOS (si applicable)

## 🖼️ Screenshots
(Si applicable)
```

### 5. Review process

1. **Review automatique** : GitHub Actions vérifie
   - Tests unitaires
   - Linting
   - Build
   - Performance (Lighthouse)

2. **Review humaine** : 
   - Code quality
   - Architecture
   - User experience
   - Documentation

3. **Merge** après approbation

## 🏆 Reconnaissance des contributeurs

Les contributeurs sont reconnus via :
- **Contributors section** dans README.md
- **All-contributors bot** pour automatiser la reconnaissance
- **Special mentions** dans les releases
- **Hall of Fame** pour les contributions majeures

### Types de contributions reconnues

- 💻 Code
- 📖 Documentation
- 🐛 Bug reports
- 💡 Ideas & Planning
- 🎨 Design
- 📹 Videos & Tutorials
- 🌍 Translation
- ✅ Tests
- 💬 Community management

## 🆘 Aide et support

### Canaux de communication

- **GitHub Issues** : Questions techniques, bugs
- **GitHub Discussions** : Discussions générales, idées
- **Discord** : [Serveur communautaire](https://discord.gg/photo3d)
- **Email** : contribute@photo3d.app

### Mentorship

Nouveau contributeur ? Cherchez les issues marquées `good first issue` ou `help wanted`.

Un mentor peut vous être assigné pour vous accompagner.

### Resources d'apprentissage

- [Three.js Documentation](https://threejs.org/docs/)
- [WebGL Fundamentals](https://webglfundamentals.org/)
- [Progressive Web Apps](https://web.dev/progressive-web-apps/)
- [Computer Vision Basics](https://opencv.org/courses/)

## 📅 Roadmap et priorités

Consultez notre [Roadmap GitHub](https://github.com/votre-username/photo-to-3d/projects/1) pour voir :

- **Q1 2024** : Amélioration algorithmes 3D
- **Q2 2024** : Support iOS natif
- **Q3 2024** : Cloud processing
- **Q4 2024** : AR/VR integration

---

**🙏 Merci de contribuer à Photo to 3D !**

Votre aide nous permet de rendre la reconstruction 3D accessible à tous.

*Last updated: {datetime.now().strftime("%Y-%m-%d")}*
