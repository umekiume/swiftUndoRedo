//
//  ContentView.swift
//  undoredo
//
//  Created by umeki on 2025/10/29.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.undoManager) private var undoManager
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \DataA.createdAt, order: .reverse) private var dataAList: [DataA]
    @Query(sort: \DataB.createdAt, order: .reverse) private var dataBList: [DataB]

    private let dataAStore: DataAStore
    private let dataBStore: DataBStore
    init(dataAStore: DataAStore,dataBStore: DataBStore) {
        self.dataAStore = dataAStore
        self.dataBStore = dataBStore
    }

    var body: some View {
        NavigationSplitView {
            List {
                Section("DataA") {
                    ForEach(dataAList) { item in
                        Text(item.title)
                            .badge(item.createdAt.formatted(date: .numeric, time: .standard))
                            .swipeActions {
                                Button(role: .destructive) {
//                                    deleteDataA(item)
                                    modelContext.delete(item)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    }

                    Button {
                        let model = DataA(title: "A - \(Date.now.formatted())")
                        modelContext.insert(model)
//                        addDataA()
                    } label: {
                        Label("Add DataA", systemImage: "plus")
                    }
                }

                Section("DataB") {
                    ForEach(dataBList) { item in
                        Text(item.note)
                            .badge(item.createdAt.formatted(date: .numeric, time: .standard))
                            .swipeActions {
                                Button(role: .destructive) {
                                    deleteDataB(item)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    }

                    Button {
                        addDataB()
                    } label: {
                        Label("Add DataB", systemImage: "plus")
                    }
                }
            }
            .navigationTitle("SwiftData Undo Sample")
            .toolbar {
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    Button("Undo") {
                        undoManager?.undo()
                    }
                    .disabled(!(undoManager?.canUndo ?? false))

                    Button("Redo") {
                        undoManager?.redo()
                    }
                    .disabled(!(undoManager?.canRedo ?? false))
                }
            }
        } detail: {
            Text("Select an item")
        }
    }

    private func addDataA() {
        Task {
            do {
                try await dataAStore.addDataA(title: "A - \(Date.now.formatted())", undoManager: undoManager)
            } catch {
                assertionFailure("Failed to save DataA: \(error)")
            }
        }
    }

    private func addDataB() {
        Task {
            do {
                try await dataBStore.addDataB(note: "B - \(Date.now.formatted())")
            } catch {
                assertionFailure("Failed to save DataB: \(error)")
            }
        }
    }

    private func deleteDataA(_ item: DataA) {
        Task {
            do {
                try await dataAStore.deleteDataA(id: item.persistentModelID, undoManager: undoManager)
            } catch {
                assertionFailure("Failed to delete DataA: \(error)")
            }
        }
    }

    private func deleteDataB(_ item: DataB) {
        Task {
            do {
                try await dataBStore.deleteDataB(id: item.persistentModelID)
            } catch {
                assertionFailure("Failed to delete DataB: \(error)")
            }
        }
    }
}



private enum PreviewData {
    static let container: ModelContainer = {
        let schema = Schema([
            DataA.self,
            DataB.self
        ])
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        return try! ModelContainer(for: schema, configurations: [configuration])
    }()

    static let store = DataAStore(modelContainer: container)
}
