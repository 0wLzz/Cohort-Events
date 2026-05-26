//
//  Pinpoint.swift
//  Cohort Events
//
//  Created by Owen Limantoro on 11/03/26.
//

import SwiftUI

struct Pinpoint : View {
    var eventCategory: EventCategory
    
//    var icon: String = "person.2.fill"
//    var color: Color = Color.blue
    
    var body: some View {
        Image(systemName: eventCategory.systemImage)
            .frame(width: 50, height: 50)
            .foregroundStyle(.white)
            .background(eventCategory.color)
            .font(.system(size: 20))
            .clipShape(Circle())
    }
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.minY))
        
        return path
    }
}

#Preview {
    Pinpoint(eventCategory: .gaming)
}
