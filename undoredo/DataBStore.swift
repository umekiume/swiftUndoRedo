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
    
    // MARK: - Fetch

    /// Fetch all DataB, sorted by creation date descending if available, otherwise by note.
    /// - Returns: Array of DataB models.
    func fetchAll() throws -> [DataB] {
        var descriptor: FetchDescriptor<DataB>
        if let createdKeyPath = DataB.self as? Any.Type { /* placeholder to satisfy compiler if no date */ }
        // Prefer a stable sort: try createdAt (if model has it), else fallback to note.
        if let createdAt = DataB.sortByCreatedAtDescriptorIfAvailable() {
            descriptor = createdAt
        } else {
            descriptor = FetchDescriptor<DataB>(sortBy: [SortDescriptor(\.note, order: .forward)])
        }
        return try modelContext.fetch(descriptor)
    }

    /// Fetch DataB items whose note contains the given keyword (case-insensitive).
    /// - Parameter keyword: Substring to search in note.
    /// - Returns: Array of matching DataB.
    func fetch(matching keyword: String) throws -> [DataB] {
        let predicate = #Predicate<DataB> { model in
            model.note.localizedStandardContains(keyword)
        }
        let descriptor = FetchDescriptor<DataB>(predicate: predicate,
                                               sortBy: [SortDescriptor(\.note, order: .forward)])
        return try modelContext.fetch(descriptor)
    }

    /// Fetch a single DataB by persistent identifier.
    /// - Parameter id: PersistentIdentifier of the model.
    /// - Returns: The DataB if it exists, otherwise nil.
    func fetch(id: PersistentIdentifier) throws -> DataB? {
        return modelContext.model(for: id) as? DataB
    }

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

extension DataB {
    /// Returns a FetchDescriptor that sorts by `createdAt` descending if the property exists.
    /// If not, returns nil so callers can fallback.
    static func sortByCreatedAtDescriptorIfAvailable() -> FetchDescriptor<DataB>? {
        // If your DataB has a `createdAt: Date` property, prefer sorting by it.
        // Replace the body below with the one-liner returning the descriptor.
        // Example if you have createdAt:
        // return FetchDescriptor<DataB>(sortBy: [SortDescriptor(\.createdAt, order: .reverse)])
        
        // Default: return nil to indicate unavailability.
        return nil
    }
}
