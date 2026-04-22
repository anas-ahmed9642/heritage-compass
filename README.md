# The Heritage Compass 🧭

A location-aware Flutter application that dynamically fetches, displays, and narrates the history of nearby cultural and heritage sites using Wikipedia's GeoSearch API, Geolocator, and native Text-to-Speech integration.

## 🚀 Key Features
* **Live Radar Discovery:** Uses native GPS to scan the user's physical surroundings.
* **Dynamic Data Fetching:** Integrates with the Wikipedia API to pull localized historical data and architectural imagery.
* **Offline Archives:** Utilizes local storage to save favorite locations for offline reading.
* **Immersive Audio:** Implements native Text-to-Speech (TTS) to read historical descriptions aloud like a documentary.

## 🏗️ Architecture & React Native Conceptual Mapping
This project was built in Flutter using `flutter_bloc` for state management. Below is a conceptual mapping of the Flutter implementations used in this app compared to their React Native equivalents.

| Concept | Flutter Implementation | React Native Equivalent |
| :--- | :--- | :--- |
| **Component State** | `setState()` inside a `StatefulWidget` | `useState()` Hook |
| **Lifecycle Setup** | `initState()` | `useEffect(() => { ... }, [])` (Mount) |
| **Lifecycle Cleanup** | `dispose()` | `useEffect(() => { return () => { ... } }, [])` (Unmount) |
| **State Management** | `flutter_bloc` (`BlocProvider`, `BlocBuilder`) | Redux Toolkit / Context API + `useReducer` |
| **List Rendering** | `ListView.builder` | `<FlatList data={...} renderItem={...} />` |
| **Routing / Navigation** | `Navigator.push(context, MaterialPageRoute(...))` | React Navigation (`navigation.navigate('Screen')`) |
| **Local Storage** | `shared_preferences` package | `AsyncStorage` |

## 🛠️ State & Lifecycle Hooks Example (StoryScreen)
To manage the audio engine, the `StoryScreen` utilizes lifecycle hooks to ensure memory is properly managed and audio stops when the component unmounts:

* **Initialization (`useEffect` equivalent):** The `FlutterTts` engine is initialized in `initState()`, setting up completion handlers.
* **State Updates (`useState` equivalent):** Toggling the audio button triggers `setState(() => isPlaying = !isPlaying)`, dynamically updating the UI to show a "Play" or "Stop" button.
* **Cleanup (`useEffect` cleanup return equivalent):** The `dispose()` method explicitly calls `flutterTts.stop()` so the audio engine is killed if the user hits the back button while the audio is still playing.