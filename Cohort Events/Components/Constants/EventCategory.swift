//
//  EventCategory.swift
//  Cohort Events
//
//  Created by Owen Limantoro on 13/03/26.
//

import Foundation
import SwiftUI

enum EventCategory: String, CaseIterable, Codable {
    case sport = "Sport"
    case gaming = "Gaming"
    case learning = "Learning"
    
    var systemImage : String {
        switch self {
        case .gaming:
            return "gamecontroller.fill"
        case .learning:
            return "book.fill"
        case .sport:
            return "figure.run"
        }
    }
    
    var color: Color {
        switch self {
        case .sport:
            return .green
        case .gaming:
            return .purple
        case .learning:
            return .blue
        }
    }
}


