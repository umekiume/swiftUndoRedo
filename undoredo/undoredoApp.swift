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
    let undoManager: UndoManager = UndoManager()
    init() {
        let schema = Schema([
            DataA.self,
        ])
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            url:URL.applicationSupportDirectory.appending(path: "dataA.store")
        )

        do {
            let container = try ModelContainer(
                for: schema,
                configurations: [modelConfiguration]
            )
            sharedModelContainer = container
//            sharedModelContainer.mainContext.undoManager = UndoManager()
            dataAStore = DataAStore(modelContainer: container)
            sharedModelContainer.mainContext.undoManager = undoManager
            let schemaB = Schema([
               DataB.self,
            ])
            
            let modelConfigurationB = ModelConfiguration(
                schema: schemaB,
                url:URL.applicationSupportDirectory.appending(path: "dataB.store")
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
        .modelContainer(
            sharedModelContainer
        )
    }
}
