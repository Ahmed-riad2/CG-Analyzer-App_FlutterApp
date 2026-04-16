# 🚜 CG Analyzer – Center of Gravity Calculator

## ⚡ Overview

**CG Analyzer** is a powerful, production-ready mobile application built with Flutter to calculate the **3D Center of Gravity (Xcg, Ycg, Zcg)** for heavy machinery—especially agricultural tractors.

Designed for real-world engineering use, the app transforms complex physics calculations into a **fast, interactive, and mobile-friendly experience**.

---

## 🎯 Why CG Analyzer?

Working with tractors on uneven terrain is risky.
A small miscalculation in the center of gravity can lead to **serious rollover accidents**.

This app eliminates manual calculations and provides engineers with **instant, accurate results directly from their mobile devices**.

---

## 🔥 Key Features

* 🧠 **Accurate Physics Engine** – Computes X, Y, and Z CG coordinates instantly
* 📱 **Cross-Platform (iOS & Android)** – Built with Flutter
* 💾 **Local Data Persistence** – Automatically saves calculation history
* 🎨 **Modern Neumorphic UI** – Clean, soft, and interactive design
* ❓ **Built-in Parameter Help** – Clear explanations for all input variables
* 🚀 **Fast & Lightweight** – Optimized for performance with minimal overhead

---

## 🛠️ Tech Stack

* **Flutter & Dart** – High-performance cross-platform development
* **shared_preferences** – Lightweight local storage solution
* **Material 3 + Custom Theme** – Modern and consistent UI system
* **Custom Widgets Architecture** – Modular and reusable components

---

## 🧩 App Architecture

The application follows a **Modular Service-Oriented Architecture**:

* **UI Layer** → Manages screens and user interaction
* **Service Layer** → Handles business logic and calculations
* **Data Layer** → Manages storage and data serialization

This structure ensures the app is **scalable, maintainable, and easy to extend** (e.g., integrating Firebase in the future).

---

## ⚙️ How It Works

1. The user inputs the required parameters:

   * F2 (Front Load)
   * F3 (Incline Load)
   * W (Total Weight)
   * WB (Wheelbase)
   * F5 (Side Load)
   * Tr (Track Width)

2. The application validates all inputs

3. The calculation engine processes the data:

   * Xcg → Calculated using moment equilibrium
   * Ycg → Derived from incline force resolution (20° angle)
   * Zcg → Computed based on side load distribution

4. Results are displayed instantly and saved automatically in the history

---

## 🎨 UI / UX Design

The application uses **Neumorphism (Soft UI)** to deliver a premium user experience:

* Soft shadows create depth and realism
* Smooth animations enhance user interaction
* Clean typography ensures readability
* Responsive layout adapts to all screen sizes

---

## 🧠 Challenges Solved

* ✅ Simplified complex state management using reusable components
* ✅ Optimized performance while preventing memory leaks
* ✅ Resolved Android build memory issues (Gradle JVM optimization)
* ✅ Delivered smooth scrolling and responsive UI behavior

---

## 🚀 Future Improvements

* Support dynamic incline angles instead of a fixed 20°
* Export results as professional PDF reports
* Add vehicle profiles with pre-filled data
* Integrate cloud storage (Firebase)
* Introduce advanced analytics and data visualization

---

## 💡 Use Cases

* Agricultural Engineers
* Mechanical Engineers
* Tractor Testing Laboratories
* Engineering Students

---

## 📸 Screenshots

<img width="376" height="567" alt="Screenshot 2026-04-14 203324" src="https://github.com/user-attachments/assets/128e2808-3886-44dd-a880-32b3f9cdd94f" /><img width="437" height="598" alt="Screenshot 2026-04-14 203613" src="https://github.com/user-attachments/assets/80a2fe0e-31bd-4cd7-beca-604759e7e86b" />
<img width="408" height="576" alt="Screenshot 2026-04-14 203400" src="https://github.com/user-attachments/assets/f1cfd84a-2360-451c-8e40-792fd5864cc0" />
<img width="395" height="581" alt="Screenshot 2026-04-14 203349" src="https://github.com/user-attachments/assets/ce92a712-5fa7-478a-b300-c6cf3c327b40" />
<img width="407" height="586" alt="Screenshot 2026-04-14 203340" src="https://github.com/user-attachments/assets/e40150d5-ea24-4505-9c80-e64ea40943da" />

---

## 🤝 Contributing

Contributions are welcome!
Feel free to fork the repository and submit a pull request.

---

## ⭐ Final Note

This is more than just a calculator.
It is a tool designed to **enhance safety, reduce operational risks, and bring engineering precision directly to the field**.

If you find this project useful, don’t forget to ⭐ star the repository!
