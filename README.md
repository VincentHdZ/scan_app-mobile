# 📱 scan_app – AI Shape Detection

**scan_APP** est une application mobile développée avec **Flutter** permettant de **reconnaître des formes géométriques via la caméra du téléphone** grâce à un **modèle d’intelligence artificielle exécuté directement sur l’appareil** (TensorFlow Lite).

Ce projet est un **prototype de vision par ordinateur embarquée (on-device AI)**.

---

# 🎯 Objectif

Démontrer qu'il est possible de :

* capturer une image via la **caméra du téléphone**
* analyser l'image avec un **modèle IA embarqué**
* identifier un objet **sans serveur ni connexion internet**

---

# 🧠 Formes reconnues

Le modèle peut identifier les formes suivantes :

* Circle
* Square
* Triangle
* Cross

Après la prise de photo, l'application affiche la **forme détectée et son score de confiance**.

---

# 📊 Dataset

Le modèle a été entraîné avec un **dataset simple d’images de formes géométriques**.

Chaque classe contient des images représentant une forme :

```
circle/
square/
triangle/
cross/
```

Pour améliorer la précision du modèle, il serait nécessaire d’utiliser :

* un **dataset plus large**
* des **variations d’angles**
* des **conditions de lumière différentes**
* des **images prises avec un téléphone**

---

# 🤖 Training du modèle

Le modèle est entraîné avec :

* **Python**
* **TensorFlow / Keras**

Pipeline d'entraînement :

```
Dataset images
     ↓
Training TensorFlow
     ↓
Export modèle
     ↓
Conversion TensorFlow Lite
     ↓
shape_classifier.tflite
```

Le modèle est ensuite intégré dans l'application Flutter via **TensorFlow Lite**.

---

# ⚙️ Stack technique

### Mobile

* **Flutter**
* **Dart**

Plugins utilisés :

* `camera`
* `tflite_flutter`
* `image`

### Intelligence artificielle

* **Python**
* **TensorFlow / Keras**
* **TensorFlow Lite**

Le modèle est exporté en **`.tflite`** afin d'être exécuté directement sur le téléphone.

---

# 🏗 Fonctionnement

```
Caméra
   ↓
Capture photo
   ↓
Prétraitement de l'image
(resize + normalization)
   ↓
Modèle TensorFlow Lite
   ↓
Classification
   ↓
Résultat affiché
```

---

# ⚠️ Limitations

Ce projet est un **prototype** et présente certaines limitations :

* dataset limité
* reconnaissance optimisée pour des formes simples
* peu de variations dans les images d'entraînement
* pas de détection en temps réel (photo uniquement)

---

# 🚀 Installation

Cloner le projet :

```bash
git clone <repo>
cd scan_APP
```

Installer les dépendances :

```bash
flutter pub get
```

Ajouter le modèle dans :

```
assets/shape_classifier.tflite
```

Puis lancer l'application :

```bash
flutter run
```

---

# 🔬 Objectif du prototype

Ce projet sert de **preuve de faisabilité** pour intégrer de la **vision par ordinateur directement dans une application mobile**.

Cette approche peut être étendue à des cas d’usage plus avancés comme :

* reconnaissance d’éléments sur un **plan architectural**
* scan d’objets techniques
* identification d’éléments dans un environnement réel
