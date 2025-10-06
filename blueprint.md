
# AutoQ Live OBS Layer System Blueprint

## Overview

This document outlines the development plan for the AutoQ Live OBS Layer System, a comprehensive broadcasting enhancement platform for OBS Studio. The system will be built using Flutter for the admin panel and a web-based frontend for the OBS browser source, all powered by a real-time backend.

## Architecture

*   **Admin Control Panel:** A Flutter application that provides a user-friendly interface for managing overlays and content in real time.
*   **Live Layer Frontend:** A web page (HTML, CSS, JavaScript) that will be used as a browser source in OBS. It will render all the graphics and animations.
*   **Backend API:** A PHP-based backend that will manage the state of the application and handle data persistence.

## Current Plan

### Phase 1: Project Scaffolding & Foundational Setup

*   **Step 1: Create Project Structure:**
    *   Organize the `lib` folder with a `src` directory containing subfolders for `api`, `models`, `services`, and `widgets`. This promotes a clean and scalable architecture.

*   **Step 2: Install Dependencies:**
    *   Add necessary packages to `pubspec.yaml` for state management, API communication, and UI enhancements.

*   **Step 3: Implement Core UI & Theme:**
    *   Develop the main application shell (`main.dart`).
    *   Create a dedicated `theme.dart` file to define the app's color scheme, typography, and widget styles, ensuring a consistent and professional look.

### Phase 2: Feature Implementation

*   **Step 4: Prayer Times Module:**
    *   Implement the service to fetch prayer times from the Aladhan API.
    *   Create the UI for managing and displaying prayer times in the admin panel.
    *   Develop the corresponding overlay for the live layer.

*   **Step 5: Image Placeholder Module:**
    *   Build the image upload and management functionality in the admin panel.
    *   Implement the image display overlay with configurable duration and countdown timers.

*   **Step 6: Additional Overlays:**
    *   Incrementally add the remaining overlays as specified in the PRD (Lower Third, News Ticker, etc.).

### Phase 3: Backend & API Integration

*   **Step 7: Develop Backend Services:**
    *   Create the PHP backend with a controller-based MVC pattern.
    *   Implement the RESTful API endpoints for managing the application state.
    *   Set up the JSON file (`stream_state.json`) for data persistence.

*   **Step 8: Connect Frontend to Backend:**
    *   Integrate the Flutter admin panel and the live layer with the backend API to ensure real-time communication.
