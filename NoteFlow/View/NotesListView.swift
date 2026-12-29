//
//  NotesListView.swift
//  NoteFlow
//
//  Created by Santhosh on 23/12/26.
//

import SwiftUI
import CoreData

struct NotesListView: View {

    @StateObject private var viewModel: NotesViewModel

    @State private var showEditor = false

    init(context: NSManagedObjectContext) {
        _viewModel = StateObject(
            wrappedValue: NotesViewModel(context: context)
        )
    }

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.filteredNotes.isEmpty {
                    emptyState
                } else {
                    notesList
                }
            }
            .navigationTitle("NoteFlow")
            .searchable(
                text: $viewModel.searchText,
                prompt: "Search notes"
            )
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showEditor = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showEditor) {
                NoteEditorView(viewModel: viewModel)
            }
            .alert(
                "Storage Error",
                isPresented: Binding(
                    get: { viewModel.errorMessage != nil },
                    set: { if !$0 {
                        viewModel.errorMessage = nil
                    }}
                )
            ) {
                Button("OK", role: .cancel) {
                    viewModel.errorMessage = nil
                }
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
        }
    }

    private var notesList: some View {
        List {
            ForEach(viewModel.filteredNotes, id: \.objectID) { note in
                
                HStack(spacing: 12){
                    
                NavigationLink {
                    NoteEditorView(
                        viewModel: viewModel,
                        existingNote: note
                    )
                } label: {
                    noteRow(note)
                }.buttonStyle(.plain)
                    
                   
                    
                    Button{
                        viewModel.togglePin(for: note)
                    } label: {
                        Image(systemName: note.isPinned ? "pin.fill" : "pin")
                                        .foregroundStyle(note.isPinned ? .orange : .gray)
                                        .frame(width: 36, height: 36)
                                        .contentShape(Rectangle())
                    }.buttonStyle(.plain)
                        .accessibilityLabel(
                            note.isPinned ? "Unpin note" : "Pin note"
                        )
                    
                    
                    
                }
                
            }
            .onDelete { offsets in
                let displayedNotes = viewModel.filteredNotes
                
                for index in offsets {
                    viewModel.deleteNote(displayedNotes[index])
                }
            }
        
        }
        .listStyle(.plain)
    }

    private func noteRow(_ note: NoteEntity) -> some View {
        
            VStack(alignment: .leading, spacing: 6) {
                
                Text(note.title ?? "Untitled")
                    .font(.headline)
                
                Text(note.content ?? "")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                
                if let date = note.updatedAt {
                    Text(date, style: .date)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .padding(.vertical, 6)
            .frame(maxWidth: .infinity,alignment: .leading)
        
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "square.and.pencil")
                .font(.system(size: 56))
                .foregroundColor(.secondary)

            Text(viewModel.searchText.isEmpty
                 ? "No notes yet"
                 : "No matching notes")
            .font(.title2)
            .fontWeight(.semibold)

            Text(!viewModel.searchText.isEmpty
                 ? "Try searching with a different keyword.":"When you create a note, it will appear here.")
            .font(.subheadline)
            .foregroundColor(.secondary)
            .multilineTextAlignment(.center)

            
            if viewModel.searchText.isEmpty {
                Button("Create a note") {
                    showEditor = true
                }
            }
        }
    }
}
