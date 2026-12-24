//
//  NoteFlowApp.swift
//  NoteFlow
//
//  Created by Santhosh on 23/12/26.
//
import SwiftUI
import CoreData

@main
struct NoteFlowApp: App {

    private let persistenceController =
        PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            NotesListView(
                context: persistenceController
                    .container.viewContext
            )
        }
    }
}
