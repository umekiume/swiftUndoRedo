//
//  undoredoApp.swift
//  undoredo
//
//  Created by umeki on 2025/10/29.
//

import SwiftUI
import SwiftData

@main
struct undoredoApp: App {
    let sharedModelContainer: ModelContainer
    let dataStore: DataStore

    init() {
        let schema = Schema([
            DataA.self,
            DataB.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            let container = try ModelContainer(for: schema, configurations: [modelConfiguration])
            sharedModelContainer = container
            dataStore = DataStore(modelContainer: container)
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView(dataStore: dataStore)
        }
        .modelContainer(sharedModelContainer)
    }
}
