//
//  DataStore.swift
//  undoredo
//
//  Created by umeki on 2025/10/29.
//

import Foundation
import SwiftData

@ModelActor
actor DataAStore {
    func addDataA(title: String, undoManager: UndoManager?) throws {
        if modelContext.undoManager == nil{
            modelContext.undoManager = undoManager
        }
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

        if modelContext.undoManager == nil{
            modelContext.undoManager = undoManager
        }
        modelContext.delete(model)
        try modelContext.save()
    }
}

@ModelActor
actor DataBStore {
    func addDataB(note: String) throws {
        modelContext.undoManager = nil

        let model = DataB(note: note)
        modelContext.insert(model)
        try modelContext.save()
    }
    func deleteDataB(id: PersistentIdentifier) throws {
        guard let model = modelContext.model(for: id) as? DataB else { return }

        modelContext.delete(model)
        try modelContext.save()
    }
}
