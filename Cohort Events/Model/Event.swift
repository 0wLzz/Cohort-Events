//
//  Event.swift
//  Cohort Events
//
//  Created by Owen Limantoro on 11/03/26.
//

import MapKit
import SwiftData
import Foundation

@Model
class Event {
    var name: String
    var datetime: Date
    var peopleJoining: Int
    var photo: Data?
    var category: EventCategory
    
    var latitude: Double
    var longtitude: Double
    
    init(name: String, latitude: Double, longtitude: Double, dateTime: Date, photo: Data? = nil, category : EventCategory, peopleJoining: Int = 0) {
        self.name = name
        self.latitude = latitude
        self.longtitude = longtitude
        self.datetime = dateTime
        self.photo = photo
        self.category = category
        self.peopleJoining = peopleJoining
    }
    
    var coordinate: CLLocationCoordinate2D {
        .init(latitude: latitude, longitude: longtitude)
    }
}

// Dummy Data
//let dummyEvents: [Event] = [
//    Event(
//        name: "iOS Study Jam",
//        latitude: -8.6705,      // Denpasar
//        longtitude: 115.2126,
//        dateTime: .now,
//        photo: Image("sample"),
//        
//        peopleJoining: 12
//    ),
//    Event(
//        name: "SwiftUI Workshop",
//        latitude: -8.5069,      // Ubud
//        longtitude: 115.2625,
//        dateTime: .now.addingTimeInterval(86400),
//        photo: Image("sample"),
//        peopleJoining: 25
//    ),
//    Event(
//        name: "Startup Networking Night",
//        latitude: -8.6484,      // Canggu
//        longtitude: 115.1385,
//        dateTime: .now.addingTimeInterval(172800),
//        photo: Image("sample"),
//        peopleJoining: 40
//    )
//]
