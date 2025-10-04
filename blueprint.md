## Eye Care App Blueprint

### Overview

This application is designed to be a comprehensive mobile companion for eye health and medication management. It will incorporate features for tracking medication schedules, performing self-administered vision tests, and gamified rewards to encourage user engagement and adherence to their eye care routines. The app will leverage both on-device machine learning and cloud-based AI for advanced diagnostics.

### Style and Design

*   **Theme:** A clean, modern, and accessible theme using Material Design 3 principles.
*   **Color Palette:** A calming and professional color scheme based on shades of blue and green, with clear visual cues for interactive elements.
*   **Typography:** The `google_fonts` package will be used to implement a clear and readable font hierarchy. `Roboto` for body text and `Montserrat` for headings.
*   **Iconography:** A consistent set of icons from the Material Icons library will be used for navigation and actions.

### Features

*   **Medication Management:**
    *   Users can add medications with details like name, dosage, and up to two daily reminder times.
    *   Push notifications for medication reminders will be handled by `flutter_local_notifications` and scheduled using `workmanager` for background reliability.
    *   Medication data will be persisted locally using `shared_preferences`.
*   **Gamified Rewards System:**
    *   Users will earn experience points (XP) for completing tasks like taking medication on time and performing eye tests.
    *   A streak system will track consecutive days of activity, managed by `shared_preferences`.
    *   Users can unlock badges and rewards based on their XP and streak progress.
*   **On-Device Eye Disease Detection:**
    *   The app will include a feature to analyze images of the user's eye for common diseases.
    *   A pre-trained TensorFlow Lite model (`.tflite`) will be used for on-device inference via the `tflite_flutter` package.
    *   Image processing will be handled by the `image` package.
*   **Cloud AI Fallback:**
    *   If the on-device model's prediction confidence is low, the app will offer to send the image and initial analysis to a cloud-based AI for a more detailed assessment.
    *   This will be simulated with a placeholder `AIService`.
*   **Audio Feedback:**
    *   The `audioplayers` package will be used to provide sound effects for successful actions (e.g., completing a test) and background music.

### Current Plan

1.  **Create initial entity files:**
    *   `lib/domain/entities/reward_entity.dart`
    *   `lib/domain/entities/streak_entity.dart`
    *   `lib/domain/entities/medication_entity.dart`
2.  **Create placeholder service files:**
    *   `lib/core/services/ai_service.dart`
3.  **Create Python script and dependencies for the ML model:**
    *   `train_eye_disease_model.py`
    *   `requirements.txt`
4.  **Fix errors in the provided service files:**
    *   Correct the code in `medication_service.dart`, `rewards_service.dart`, and `ml_service.dart` to align with the newly created entities and project structure.
