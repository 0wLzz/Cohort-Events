//
//  TopBar.swift
//  Cohort Events
//
//  Created by Owen Limantoro on 10/03/26.
//

import SwiftUI

struct TopBar: View {
    var body: some View {
        HStack {
//            Label("10 Events", systemImage: "mappin.and.ellipse")
//                .padding(Edge.Set.leading, 15)
//            Spacer()
//            Label("1 Joined", systemImage: "person.2.fill")
//                .padding(Edge.Set.trailing, 15)
            
            Spacer()
            
            Text("Cohort Events")
                .font(Font.title2.bold())
            
            Spacer()            
        }
        .padding(Edge.Set.all, 15)
        .background(Material.regular)
        .cornerRadius(25)
        .foregroundStyle(Color(.blue))
    }
}

#Preview {
    TopBar().background(Color.black)
}
