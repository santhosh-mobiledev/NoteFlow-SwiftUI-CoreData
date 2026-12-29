//
//  NotesViewModel.swift
//  NoteFlow
//
//  Created by Santhosh on 23/12/26.
//

import Foundation
import CoreData
import Combine

@MainActor
final class NotesViewModel: ObservableObject {

    @Published private(set) var notes: [NoteEntity] = []
    @Published var searchText = ""
    @Published var errorMessage: String?

    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
        fetchNotes()
    }

    var filteredNotes: [NoteEntity] {
        let query = searchText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !query.isEmpty else {
            return notes
        }

        return notes.filter { note in
            (note.title ?? "")
                .localizedCaseInsensitiveContains(query)
            ||
            (note.content ?? "")
                .localizedCaseInsensitiveContains(query)
        }
    }

    func fetchNotes() {
        let request: NSFetchRequest<NoteEntity> =
            NoteEntity.fetchRequest()

        request.sortDescriptors = [
            NSSortDescriptor(key: "isPinned", ascending: false),
            NSSortDescriptor(
                key: "updatedAt",
                ascending: false
            )
        ]

        do {
            notes = try context.fetch(request)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    @discardableResult
    func saveNote(
        title: String,
        content: String,
        existingNote: NoteEntity? = nil
    ) -> Bool {

        let cleanTitle = title.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        let cleanContent = content.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !cleanTitle.isEmpty ||
              !cleanContent.isEmpty else {
            return false
        }

        let note: NoteEntity

        if let existingNote = existingNote {
            note = existingNote
        } else {
            note = NoteEntity(context: context)
            note.id = UUID()
            note.createdAt = Date()
        }

        note.title = cleanTitle.isEmpty
            ? "Untitled"
            : cleanTitle

        note.content = content
        note.updatedAt = Date()

        return saveContext()
    }

    func deleteNote(_ note: NoteEntity) {
        context.delete(note)
        _ = saveContext()
    }

    private func saveContext() -> Bool {
        do {
            if context.hasChanges {
                try context.save()
            }

            fetchNotes()
            return true

        } catch {
            context.rollback()
            errorMessage = error.localizedDescription
            fetchNotes()
            return false
        }
    }
    
    func togglePin(for note:NoteEntity) {
        note.isPinned.toggle()
        note.updatedAt = Date()
        _ = saveContext()
        
    }
    
    
    
}
