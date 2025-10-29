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
            DataA.self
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

            let schemaB = Schema([
                DataB.self
            ])
            let modelConfigurationB = ModelConfiguration(
                schema: schemaB,
                isStoredInMemoryOnly: false
            )

            let containerB = try ModelContainer(
                for: schemaB,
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
        .modelContainer(sharedModelContainer)
    }
}
