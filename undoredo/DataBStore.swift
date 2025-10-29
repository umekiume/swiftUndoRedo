//
//  DataAStore.swift
//  undoredo
//
//  Created by umeki on 2025/10/29.
//

import Foundation
import SwiftData

@ModelActor
actor DataBStore {
    // UndoManager is not used for DataB to avoid conflicts with DataA's undo handling.
    func addDataB(note: String) throws {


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
