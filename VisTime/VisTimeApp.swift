//
//  VisTimeApp.swift
//  VisTime
//
//  Created by Chenluo Deng on 9/28/25.
//

import SwiftUI
import SwiftData

@main
struct VisTimeApp: App {
    let sharedContainer: ModelContainer = {
        let schema = Schema([Event.self])
        
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    var body: some Scene {
        WindowGroup {
            ContentView().modelContainer(sharedContainer)
        }
    }
}
