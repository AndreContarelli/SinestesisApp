<div align="center">
  <img src="assets/Sensoria.jpg" width="120" alt="Sensória App Icon"/>
  <h1>Sensória</h1>
  <p>
    <strong>Turning sound and light from your surroundings into personalized synesthetic visual experiences.</strong>
  </p>

  <a href="https://apps.apple.com/br/app/sens%C3%B3ria/id6761561604">
    <img src="https://img.shields.io/badge/App_Store-0D96F6?style=for-the-badge&logo=apple&logoColor=white" alt="Download on the App Store"/>
  </a>
  <img src="https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=ios&logoColor=white" alt="iOS"/>
  <img src="https://img.shields.io/badge/Swift-F05138?style=for-the-badge&logo=swift&logoColor=white" alt="Swift"/>
  <img src="https://img.shields.io/badge/UIKit_%26_SpriteKit-2396F3?style=for-the-badge" alt="UIKit and SpriteKit"/>
</div>

---

## ✨ About the App

**Sensória** (repository `SinestesisApp`) is a native iOS application developed during the **Apple Developer Academy | Mackenzie** program. Inspired by the neurological phenomenon of **synesthesia**, the app uses the iPhone's microphone and camera sensors to capture real-time audio frequencies, sound amplitude, and ambient luminosity — transforming your environment into a unique, animated visual composition.

Each captured experience can be named, saved locally, and pinned to the exact location where it was created on an interactive map, allowing users to revisit and explore their sensory memories over time.

---

## 🎨 How Synesthesia Works

Sensória maps real-world sensory inputs from `AVFoundation` and `Accelerate` directly into dynamic `SpriteKit` visuals:

| Sensor Input | Analysis | Visual Output (`SpriteKit`) |
| --- | --- | --- |
| **Low Frequencies (Bass)** | FFT band separation (`FrequencyViewModel`) | Pulsing circles (`SKShapeNode`) |
| **Mid Frequencies** | FFT band separation (`FrequencyViewModel`) | Rounded squares in circular orbit |
| **High Frequencies (Treble)** | FFT band separation (`FrequencyViewModel`) | Rounded triangles with linear motion |
| **Sound Amplitude (PCM)** | Audio buffer processing (`AmplitudeViewModel`) | Controls shape density, speed, opacity & background tone |
| **Ambient Luminosity** | Camera pixel brightness (`LightViewModel`) | Sets color temperature palette (cold / neutral / hot) & glow |

---

## 🚀 Key Features

- **10-Second Sensory Capture:** Simultaneously records microphone audio (FFT frequency bands + PCM amplitude) and camera luminosity to compose a personalized experience.
- **Interactive Visual Scene:** Renders animated geometric shapes, glow effects, and `SKEmitterNode` particle effects inside a `SpriteKit` scene (`SynesthesiaScene`).
- **Map-Based Memories:** Displays saved synesthetic experiences as custom pins on a dark-themed `MapKit` map using `CoreLocation`.
- **Search & Persistence:** Stores experiences locally with `CoreData` (`SynesthesiaCD`) and lets users search and replay saved experiences anytime.

---

## 🛠️ Built With

- **Language:** Swift
- **Architecture:** MVVM (`Model` / `View` / `ViewModel`)
- **UI & Graphics:** `UIKit`, `SpriteKit`
- **Sensors & Signal Processing:** `AVFoundation` (`AVAudioEngine`, `AVCaptureSession`), `Accelerate` (FFT)
- **Location & Storage:** `MapKit`, `CoreLocation`, `CoreData`

---

## 📂 Project Structure

```text
SinestesiApp/
└── SinestesiApp/
    ├── AppDelegate.swift
    ├── SceneDelegate.swift
    ├── CoreData/
    │   ├── CoreDataController.swift
    │   ├── DataModel.swift
    │   └── SynesthesiaCD.xcdatamodeld
    ├── Model/
    │   ├── ExperienceModel.swift
    │   └── ObjectsModel.swift
    ├── View/
    │   ├── HomeViewController.swift
    │   ├── SynesthesiaViewController.swift
    │   ├── SheetViewController.swift
    │   ├── SaveSheetViewController.swift
    │   ├── LoadingView.swift
    │   └── Components/
    └── ViewModel/
        ├── AmplitudeViewModel.swift
        ├── FrequencyViewModel.swift
        ├── LightViewModel.swift
        ├── SpeechAudioViewModel.swift
        ├── SensorsViewModel.swift
        └── SynesthesiaScene.swift
```

---

## 👥 Team

Developed at **Apple Developer Academy | Mackenzie** by:

- **André Contarelli Lima** — [GitHub](https://github.com/AndreContarelli)
- **Emanuela Caetano**
- **João Pedro Pioltini** — [GitHub](https://github.com/JoaoPioltini)
- **Luigj Gu** — [GitHub](https://github.com/7uigi)

---

<div align="center">
  <a href="https://apps.apple.com/br/app/sens%C3%B3ria/id6761561604">Available on the App Store</a>
</div>
