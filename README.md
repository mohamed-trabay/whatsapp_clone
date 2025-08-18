# WhatsApp Clone - Flutter

A WhatsApp-style chat application UI built with Flutter.  
This project demonstrates **pixel-perfect UI**, **Dark/Light mode support**, and **micro-interactions** using modular widgets.

---

## Features
- Home chat list, chat conversation, and story/status screens.
- Light and Dark mode support with separate backgrounds.
- Animated message insertion in chat (micro-interaction).
- Custom `MessageInput` with:
  - Add button for attachments.
  - Microphone icon.
  - Send button with adaptive color.
- Pixel-perfect UI with colors, spacing, and fonts similar to WhatsApp.
- Modular widget architecture (MVVM pattern).

---

## Architecture
The project follows **MVVM** principles:  
- **Models:** `Message`, `Story`, etc.  
- **ViewModels:** Manage the state of messages and UI logic.  
- **Views:** UI widgets (`ChatViewBody`, `MessageBubble`, `MessageInput`, `ChatAppBar`, etc.)  

---

## Packages Used
Below are the main packages used in this project:

| Package | Version | Purpose |
|---------|---------|---------|
| bloc | ^9.0.0 | State management |
| flutter_bloc | ^9.1.1 | Bloc pattern implementation |
| chat_bubbles | ^1.7.0 | Chat message bubble UI |
| flutter_screenutil | ^5.9.3 | Responsive sizing for different screen sizes |
| flutter_svg | ^2.2.0 | SVG icon support |
| go_router | ^16.1.0 | Navigation and routing |
| story_view | ^0.16.6 | Stories/status UI |
| cupertino_icons | ^1.0.8 | iOS style icons |

> Make sure to run `flutter pub get` to install all dependencies.

---

## Fonts
- SFProText font family used with weights: 400, 500, 700.  
- Fonts are located in `assets/fonts/` and declared in `pubspec.yaml`.

---



---

## Getting Started
1. Clone the repository:  
   ```bash
   git clone https://github.com/mohamed-trabay/whatsapp_clone.git
