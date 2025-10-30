//
//  DataAStore.swift
//  undoredo
//
//  Created by umeki on 2025/10/29.
//

import Foundation
import SwiftData

@ModelActor
actor DataAStore {

    func setUndoManager(_ undoManager: UndoManager) {
//        Task { [weak self] in
//            await self?.setUndoManagerAsync(undoManager)
//        }
    }
    /// Fetch DataB items whose note contains the given keyword (case-insensitive).
    /// - Parameter keyword: Substring to search in note.
    /// - Returns: Array of matching DataB.
    func fetchAll() throws -> [DataA] {
        let predicate = #Predicate<DataA> { model in
            true
        }
        let descriptor = FetchDescriptor<DataA>(
            predicate: predicate,
            sortBy: [SortDescriptor(\.title, order: .forward)]
        )
        return try modelContext
            .fetch(descriptor)
            .sorted(by: {$0.createdAt < $1.createdAt})
    }

    func edit(id: PersistentIdentifier) throws {
        guard let model = modelContext.model(for: id) as? DataA else { return }
        //        guard let model = try? fetchAll().first(where: {$0.id == id})else { return }
        model.title += " edited"

        try modelContext.save()
    }

    // UndoManager is handled only for DataA to support undo operations.
    func addDataA(title: String, undoManager: UndoManager?) throws {
        if modelContext.undoManager == nil {
            modelContext.undoManager = undoManager
        }
        let model = DataA(title: title)
        modelContext.insert(model)
        try modelContext.save()
    }

    func deleteDataA(id: PersistentIdentifier, undoManager: UndoManager?) throws
    {
        guard let model = modelContext.model(for: id) as? DataA else { return }

        if modelContext.undoManager == nil {
            modelContext.undoManager = undoManager
        }
        modelContext.delete(model)
        try modelContext.save()
    }
}
