//
//  Cohort_EventsApp.swift
//  Cohort Events
//
//  Created by Owen Limantoro on 10/03/26.
//

import SwiftUI
import SwiftData

@main
struct Cohort_EventsApp: App {
    var body: some Scene {
        WindowGroup {
            MainView()
        }
        .modelContainer(for: Event.self, inMemory: false, isAutosaveEnabled: true)
    }
}

#Preview {
    MainView()
}
