//
//  EventItemView.swift
//  VisTime
//
//  Created by Chenluo Deng on 9/28/25.
//

import SwiftUI

struct EventItemView: View {
    var event: Event
    
    var body: some View {
        HStack{
            VStack(alignment: .leading) {
                Text("\(event.eventName)").font(.headline)
                Text(event.eventDateString)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Text("\(event.countDownDate)")
                .font(.title)
                .foregroundColor(event.countDownDate == 0 ? .accentColor : .primary)
                .fontWeight(event.countDownDate == 0 ? .bold : .regular)
                .monospaced()
        }.padding()
    }
}

#Preview {
    EventItemView(event: Event.getSampleEvent())
}
