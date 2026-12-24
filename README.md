# NoteFlow – Notes App

NoteFlow is a simple and intuitive iOS notes application built using **SwiftUI, Core Data, and MVVM architecture**. It allows users to create, edit, delete, and search notes with locally stored data.

## Features

- Create new notes
- Edit existing notes
- Delete notes
- Search notes by title and content
- Automatically save notes locally using Core Data
- Display notes sorted by last modified date

## Screenshots

### Notes List
![Notes List](Screenshots/notes-list.png)

### Create and Edit Note
![Note Editor](Screenshots/note-editor.png)

### Search Notes
![Search Notes](Screenshots/search-notes.png)

## Technologies Used

- **Language:** Swift
- **UI Framework:** SwiftUI
- **Local Database:** Core Data
- **Architecture:** MVVM
- **IDE:** Xcode

## Architecture

The project follows the Model-View-ViewModel (MVVM) architecture.

- **Model:** Core Data entity used to represent note information.
- **View:** SwiftUI screens responsible for displaying the user interface.
- **ViewModel:** Manages note-related business logic, data fetching, searching, and updates.
- **Persistence:** Handles Core Data stack and local data storage.

## Project Structure

```text
NoteFlow/
├── NoteFlowApp.swift
├── Persistence.swift
├── View/
│   ├── NotesListView.swift
│   └── NoteEditorView.swift
├── ViewModel/
│   └── NotesViewModel.swift
└── NoteFlow.xcdatamodeld/
```

## Getting Started

1. Clone this repository.
2. Open `NoteFlow.xcodeproj` in Xcode.
3. Select an iOS simulator.
4. Build and run the application.

## Learning Objectives

This project was developed to gain practical experience with:

- SwiftUI and declarative UI development
- Core Data for local persistence
- MVVM architecture
- State management using `@StateObject`, `@ObservedObject`, and `@Published`
- Data handling and search functionality

## Author

**Santhosh S**

GitHub: [santhosh-mobiledev](https://github.com/santhosh-mobiledev)