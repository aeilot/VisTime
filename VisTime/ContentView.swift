//
//  ContentView.swift
//  VisTime
//
//  Created by Chenluo Deng on 9/28/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Event.eventDate) private var events: [Event]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(events) { event in
                    NavigationLink {
                        EventDetailView(event: event)
                    } label: {
                        EventItemView(event: event)
                    }
                }
            }
            #if os(macOS)
            .listStyle(.inset)
            #else
            .listStyle(.insetGrouped)
            #endif
            .navigationTitle("VisTime")
            .toolbar{
                ToolbarItem(placement: .automatic) {
                    Button(action: addEvent) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
    
    func addEvent(){
        let newEvent = Event(eventName: "New Event", eventDate: Date())
        modelContext.insert(newEvent)
    }
}

#Preview {
    ContentView().modelContainer(for: Event.self, inMemory: true)
}
