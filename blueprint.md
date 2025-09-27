# Blueprint for Flutter SPX-GC Clone

## Overview

This document outlines the development plan for a Flutter-based application that emulates the core functionalities of SPX-GC, a graphics controller for live video productions. The application will leverage Flutter for a cross-platform user interface, providing dynamic, controllable graphics overlays, primarily for OBS Studio through browser source functionality. The architecture will focus on Flutter's strengths for UI development and state management.

## Project Outline: Features and Design

The application aims to replicate the following key features of SPX-GC, adapted for a Flutter environment:

### Core Functionalities

*   **Project Management**: Organize rundowns and templates into distinct projects.
*   **Rundown Creation**: Create and manage ordered lists (rundowns) of graphic elements.
*   **Template Assignment**: Associate HTML graphic templates with a project.
*   **Rundown Item Management**: Add, edit, duplicate, and delete template instances within a rundown.
*   **Data Entry**: Input data into fields defined by a template.
*   **Playout Control**: Start, stop, and continue graphic animations for rundown items.
*   **Live Update**: Update the content of an already playing graphic in real-time.
*   **OBS Output (Renderer)**: Provide an HTML output via a URL that OBS can use as a browser source (will be simulated/conceptualized in Flutter initially, as direct HTML serving requires a separate server component).
*   **External API Control**: Allow third-party systems to control graphics (UI representation initially).
*   **Template Definition**: Define editable fields and playout characteristics within templates (conceptualized as a UI for template field definition).
*   **Configuration Management**: Manage application settings.

### Material Design & Theming

The application will adhere to Material Design 3 principles, including:
*   **Color Schemes**: Utilizing `ColorScheme.fromSeed` for a harmonious palette.
*   **Typography**: Consistent `TextTheme` with `google_fonts`.
*   **Component Theming**: Customizing Material components like `AppBar` and `ElevatedButton`.
*   **Dark/Light Mode**: Support for light and dark themes with a toggle.

### Architecture

*   **State Management**: `provider` will be used for app-wide state management.
*   **Data Flow**: Unidirectional data flow from data sources through services/repositories to state management and UI.
*   **Layered Architecture**: Separation into presentation, domain, and data layers.

## Current Plan: Graphics Template Management

This phase will focus on creating the infrastructure for managing graphic templates and their editable fields. Since directly parsing HTML/JavaScript from local files within a Flutter app for dynamic UI generation is complex and outside Flutter's typical capabilities, we will simulate this by defining templates and their fields directly within the Flutter application's code as data models. This will allow us to proceed with dynamic form generation and data entry.

**Steps:**

1.  **Create `lib/template.dart`**:
    *   Define `TemplateField` model (e.g., `id`, `label`, `type`, `defaultValue`, `options`).
    *   Define `TemplateDefinition` model (e.g., `id`, `name`, `fields`).
    *   Create `TemplateProvider` to manage available templates.
2.  **Populate Sample Templates**: Add a few hardcoded `TemplateDefinition` instances to `TemplateProvider` for testing (e.g., a "Lower Third" template with text fields).
3.  **Integrate `TemplateProvider`**: Ensure `TemplateProvider` is available via `ChangeNotifierProvider` in `main.dart`.
4.  **Enhance `RundownListScreen` Navigation**: Modify the `RundownListScreen` to allow selecting a rundown and navigating to a `RundownItemScreen`.
5.  **Create `lib/rundown_item.dart`**:
    *   Define `RundownItem` model (e.g., `id`, `rundownId`, `templateDefinitionId`, `data`).
    *   Create `RundownItemProvider` to manage rundown items.
6.  **Create `RundownItemScreen`**:
    *   Display a list of `RundownItem`s for the selected rundown.
    *   Add a Floating Action Button to add new `RundownItem`s.
    *   Implement an `AddRundownItemDialog` to select a `TemplateDefinition` and eventually input data.
7.  **Create `TemplateEditor` Widget**: A dynamic widget that renders input fields based on a `TemplateDefinition`'s `fields` property. This will be initially integrated into `AddRundownItemDialog`.
8.  **Run `flutter pub get`**: To ensure any new dependencies are fetched.
9.  **Analyze and fix any issues**: Use `flutter analyze` and `flutter fix --apply .`

## Completed Phases:

### Initial Application Setup and Project Management

*   **`blueprint.md` created.**
*   **`google_fonts` and `provider` dependencies added.**
*   **`lib/theme.dart` created**: Defined the application's theme using Material 3, `ColorScheme.fromSeed`, and `google_fonts`.
*   **`lib/main.dart` updated**:
    *   Integrated `ThemeProvider` and the defined themes.
    *   Set up the initial `MaterialApp` with theme and home screen.
    *   Created a basic `MyHomePage` widget.
    *   Implemented `Project` model and `ProjectProvider` for state management.
    *   Created `ProjectScreen` to list projects.
    *   Implemented `AddProjectDialog` to add new projects.
*   **Resolved `undefined_getter` error** in `lib/theme.dart`.
*   **No issues found** after running `flutter analyze`.

### Rundown Creation and Management

*   **`blueprint.md` updated** to reflect this phase.
*   **`lib/rundown.dart` created**: Defined the `Rundown` model and `RundownProvider`.
*   **`lib/main.dart` updated**:
    *   Integrated `RundownProvider` into the `MultiProvider`.
    *   Enhanced `ProjectScreen` for navigation to `RundownListScreen`.
    *   Created `RundownListScreen` to display rundowns for a project.
    *   Implemented `AddRundownDialog` for adding new rundowns.
*   **No issues found** after running `flutter pub get` and `flutter analyze`.
