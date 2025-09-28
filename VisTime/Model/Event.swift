//
//  Event.swift
//  VisTime
//
//  Created by Chenluo Deng on 9/28/25.
//

import SwiftData
import SwiftUI
import Foundation

@Model
class Event: Codable{
    var eventName: String
    var eventDate: Date
    
    @Transient var eventDateString: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: eventDate)
    }
    
    @Transient var countDownDate: Int {
        let currentDate = Date()
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day], from: currentDate, to: eventDate)
        return components.day ?? 0
    }
    
    init(eventName: String, eventDate: Date) {
        self.eventName = eventName
        self.eventDate = eventDate
    }
    
    enum codingKeys: CodingKey {
        case eventName
        case eventDate
    }
        
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: codingKeys.self)
        try container.encode(eventName, forKey: .eventName)
        try container.encode(eventDate, forKey: .eventDate)
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: codingKeys.self)
        eventName = try container.decode(String.self, forKey: .eventName)
        eventDate = try container.decode(Date.self, forKey: .eventDate)
    }
    
    static func getSampleEvent() -> Event {
        return Event(eventName: "Sample Event", eventDate: Date())
    }
}
