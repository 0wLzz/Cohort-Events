//
//  MainView.swift
//  Cohort Events
//
//  Created by Owen Limantoro on 14/03/26.
//

import SwiftUI

struct MainView : View {
    var body: some View {
        TabView{
            Tab("Map", systemImage: "map.fill") {
                MapView()
            }
            
            Tab("List", systemImage: "list.bullet") {
                ListView()
            }
        }
    }
}
