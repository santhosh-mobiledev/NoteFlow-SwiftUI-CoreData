//
//  Persistence.swift
//  NoteFlow
//
//  Created by Santhosh on 23/12/26.
//
import CoreData

struct PersistenceController {

    static let shared = PersistenceController()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {

        container = NSPersistentContainer(
            name: "NoteFlow"
        )

        if inMemory {
            container.persistentStoreDescriptions
                .first?.url = URL(fileURLWithPath: "/dev/null")
        }

        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Core Data error: \(error)")
            }
        }

        container.viewContext
            .automaticallyMergesChangesFromParent = true
    }
}
