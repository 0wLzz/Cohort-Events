//
//  MapView.swift
//  Cohort Events
//
//  Created by Owen Limantoro on 10/03/26.
//

// To Do List
// - Make the Popmark Active or open a model for an Image
// - Make it dynamic (can add event by tapping down the location in the map)
// - Sync the Data
// - Add Image Form
// - Fix the Joined Button (its not activating at the edge)
// - Maybe add instruction so that people can understand
// - Add App Image and Think of a Name
// - Add some Finishing Touches

import SwiftUI
import MapKit
import SwiftData

struct MapView: View {
    @Environment(\.modelContext) private var context
    
    let manager = CLLocationManager()
    
    // MapCameraPosition.automatic
    @State private var cameraPosition : MapCameraPosition = .automatic
    @Query private var events : [Event]
    
    // ShowPopUp
    @State private var selectedEvent: Event? = nil
    
    private func addEvent(at coordinate: CLLocationCoordinate2D) {
        let newEvent = Event(
            name: "New Event",
            latitude: coordinate.latitude,
            longtitude: coordinate.longitude,
            dateTime: .now,
            photo: nil,
            category: .learning,
        )

        context.insert(newEvent)
    }
    
    var body: some View {
        ZStack {
            MapReader { proxy in
                Map(position: $cameraPosition) {
                    // User Location
                    UserAnnotation()
                    
                    // Adding Events
                    ForEach(events) { event in
                        Annotation(event.name, coordinate: event.coordinate) {
                            Button{
                                selectedEvent = event
                            } label: {
                                Pinpoint(eventCategory: event.category)
                                    .shadow(color: Color.black.opacity(0.1), radius: 2)
                            }
                        }
                    }
                }
                .gesture(
                    LongPressGesture()
                        .sequenced(before: DragGesture(minimumDistance: 0))
                        .onEnded { value in
                            switch value {
                                case
                                    /// The First Gesture has ended
                                    .second(true, let drag):
                                        if let location = drag?.location,
                                           let coordinate = proxy.convert(location, from: LocalCoordinateSpace.local) {
                                            addEvent(at: coordinate)
                                        }
                                default:
                                    break
                                }
                            }
                )
            }
            .sheet(item: $selectedEvent){ event in
                DetailForm( eventItem: event)
                .presentationDetents([.height(250), .large])
            }
            
            // Location Button
            .mapControls{
                MapUserLocationButton()
            }
            .onAppear {
                // Ask Access to User for Location (one time)
                manager.requestWhenInUseAuthorization()
            
                // Bali Coordinates (Hardcoded)
                let bali = CLLocationCoordinate2D(latitude: -8.378402, longitude: 115.134465)
                let baliSpan = MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
                let baliRegion = MKCoordinateRegion(center: bali, span: baliSpan)
                
                self.cameraPosition = .region(baliRegion)
            }
            
            VStack{
                TopBar()
                    .padding(Edge.Set.leading, 20)
                    .padding(Edge.Set.trailing, 70)
                    .padding(.top, 15)
                    .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 0)
                Spacer()
            }
        }
    }
}

#Preview {
    MapView()
}
