//
//  DataStore.swift
//  undoredo
//
//  Created by umeki on 2025/10/29.
//

import Foundation
import SwiftData

@ModelActor
actor DataStore {
    func addDataA(title: String, undoManager: UndoManager?) throws {
        modelContext.undoManager = undoManager
        defer { modelContext.undoManager = nil }

        let model = DataA(title: title)
        modelContext.insert(model)
        try modelContext.save()
    }

    func addDataB(note: String) throws {
        modelContext.undoManager = nil

        let model = DataB(note: note)
        modelContext.insert(model)
        try modelContext.save()
    }

    func deleteDataA(id: PersistentIdentifier, undoManager: UndoManager?) throws {
        guard let model = modelContext.model(for: id) as? DataA else { return }

        modelContext.undoManager = undoManager
        defer { modelContext.undoManager = nil }

        modelContext.delete(model)
        try modelContext.save()
    }

    func deleteDataB(id: PersistentIdentifier) throws {
        guard let model = modelContext.model(for: id) as? DataB else { return }

        modelContext.delete(model)
        try modelContext.save()
    }
}
