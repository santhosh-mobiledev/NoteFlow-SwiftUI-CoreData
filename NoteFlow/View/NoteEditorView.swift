//
//  NoteEditorView.swift
//  NoteFlow
//
//  Created by Santhosh on 23/12/26.
//

import SwiftUI

struct NoteEditorView: View {

    @ObservedObject var viewModel: NotesViewModel

    @Environment(\.dismiss) private var dismiss

    private let existingNote: NoteEntity?

    @State private var title: String
    @State private var content: String

    init(
        viewModel: NotesViewModel,
        existingNote: NoteEntity? = nil
    ) {
        self.viewModel = viewModel
        self.existingNote = existingNote

        _title = State(
            initialValue: existingNote?.title ?? ""
        )

        _content = State(
            initialValue: existingNote?.content ?? ""
        )
    }

    private var canSave: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        ||
        !content.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {

                TextField("Title", text: $title)
                    .font(.title)
                    .fontWeight(.bold)

                Divider()

                TextEditor(text: $content)
                    .font(.body)

            }
            .padding()
            .navigationTitle(
                existingNote == nil ? "New Note" : "Edit Note"
            )
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let success = viewModel.saveNote(
                            title: title,
                            content: content,
                            existingNote: existingNote
                        )

                        if success {
                            dismiss()
                        }
                    }
                    .disabled(!canSave)
                }
            }
        }
    }
}
