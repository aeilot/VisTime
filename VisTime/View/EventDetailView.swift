//
//  EventItemView.swift
//  VisTime
//
//  Created by Chenluo Deng on 9/28/25.
//

import SwiftUI

struct EventDetailView: View {
    @Bindable var event: Event
    
    var body: some View {
        VStack{
            TextField("Event Name", text: $event.eventName)
                .font(.largeTitle)
                .padding()
            DatePicker("Event Date", selection: $event.eventDate, displayedComponents: [.date])
            Spacer()
        }.padding()
    }
}

#Preview {
    EventItemView(event: Event.getSampleEvent())
}
