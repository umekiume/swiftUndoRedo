//
//  undoredoApp.swift
//  undoredo
//
//  Created by umeki on 2025/10/29.
//

import SwiftData
import SwiftUI

@main
struct undoredoApp: App {
    let sharedModelContainer: ModelContainer
    let dataAStore: DataAStore
    let dataBStore: DataBStore

    init() {
        let schema = Schema([
            DataA.self, DataB.self,
        ])

        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false
        )

        do {
            let container = try ModelContainer(
                for: schema,
                configurations: [modelConfiguration]
            )
            sharedModelContainer = container

            dataAStore = DataAStore(modelContainer: container)

            let modelConfigurationB = ModelConfiguration(
                schema: schema,
                isStoredInMemoryOnly: false
            )

            let containerB = try ModelContainer(
                for: schema,
                configurations: [modelConfigurationB]
            )

            dataBStore = DataBStore(modelContainer: containerB)
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView(dataAStore: dataAStore, dataBStore: dataBStore)
        }
        .modelContainer(
            for: [
                DataA.self,
                DataB.self,
            ],
            inMemory: false,
            isUndoEnabled: true
        )
    }
}
