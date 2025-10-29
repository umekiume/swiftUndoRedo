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
    // UndoManager is handled only for DataA to support undo operations.
    func addDataA(title: String, undoManager: UndoManager?) throws {
        if modelContext.undoManager == nil {
            modelContext.undoManager = undoManager
        }
        let model = DataA(title: title)
        modelContext.insert(model)
        try modelContext.save()
    }

    func deleteDataA(id: PersistentIdentifier, undoManager: UndoManager?) throws {
        guard let model = modelContext.model(for: id) as? DataA else { return }

        if modelContext.undoManager == nil {
            modelContext.undoManager = undoManager
        }
        modelContext.delete(model)
        try modelContext.save()
    }
}
