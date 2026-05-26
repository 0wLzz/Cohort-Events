//
//  ListView.swift
//  Cohort Events
//
//  Created by Owen Limantoro on 14/03/26.
//

import SwiftUI
import SwiftData

struct ListView: View {
    
    @Environment(\.modelContext) private var context
    @Query var events: [Event]
    
    var body: some View {
        NavigationStack {
            VStack{
                Text("Cohort Events")
                    .font(Font.title)
                                
                List{
                    ForEach(events) { event in
                        NavigationLink(destination: DetailForm(eventItem: event)) {
                            Text(event.name)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ListView()
}
