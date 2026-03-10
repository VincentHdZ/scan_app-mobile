# 📱 scan_app – AI Shape Detection

**scan_app** is a mobile application built with **Flutter** that can **recognize geometric shapes using the phone camera** thanks to an **on-device artificial intelligence model** (TensorFlow Lite).

This project is a **prototype of embedded computer vision (on-device AI)**.

---

# 🎯 Objective

Demonstrate that it is possible to:

* capture an image using the **phone camera**
* analyze the image with an **embedded AI model**
* identify an object **without any server or internet connection**

---

# 🧠 Recognized Shapes

The model can identify the following shapes:

* Circle
* Square
* Triangle
* Cross

After taking a photo, the application displays the **detected shape and its confidence score**.

---

# 📊 Dataset

The model was trained using a **simple dataset of geometric shape images**.

Each class contains images representing a shape:


```
circle/
square/
triangle/
cross/
```


To improve the model accuracy, it would be necessary to use:

* a **larger dataset**
* **different angles**
* **various lighting conditions**
* **images captured with a mobile phone**

---

# 🤖 Model Training

The model is trained with:

* **Python**
* **TensorFlow / Keras**

Training pipeline:


```
Dataset images
    ↓
TensorFlow training
    ↓
Model export
    ↓
TensorFlow Lite conversion
    ↓
shape_classifier.tflite
```

The model is then integrated into the Flutter application using **TensorFlow Lite**.

---

# ⚙️ Tech Stack

### Mobile

* **Flutter**
* **Dart**

Plugins used:

* `camera`
* `tflite_flutter`
* `image`

### Artificial Intelligence

* **Python**
* **TensorFlow / Keras**
* **TensorFlow Lite**

The model is exported as a **`.tflite`** file to run directly on the device.

---

# 🏗 How It Works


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

This project is a **prototype** and has some limitations:

* limited dataset
* recognition optimized for simple shapes
* limited variation in training images
* no real-time detection (photo capture only)

---

# 🚀 Installation

Clone the project:

```bash
git clone <repo>
cd scan_APP

Install dependencies:

```bash
flutter pub get
```

Add the model to:

```
assets/shape_classifier.tflite
```

Then run the application:

```bash
flutter run
```

---

# 🔬 Prototype Goal

This project serves as a proof of concept for integrating computer vision directly into a mobile application.

This approach can be extended to more advanced use cases such as:

* recognizing elements on an **architectural plan**
* scanning technical objects
* identifying elements in a **real-world environment**
