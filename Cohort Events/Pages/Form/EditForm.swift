//
//  DetailForm.swift
//  Cohort Events
//
//  Created by Owen Limantoro on 11/03/26.
//

import SwiftUI
import PhotosUI
import SwiftData

struct EditForm: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    
    @State var event: Event
    @State var eventImage: PhotosPickerItem? = nil
    @State private var selectedImage: Image?
    
    @State private var eventName: String
    @State private var eventDate: Date
    @State private var eventCategory: EventCategory
    
    // Closure
    var onDelete: (() -> Void)?
    
    init(event: Event, onDelete: (() -> Void)? = nil) {
        self.event = event
        self.onDelete = onDelete
        
        _eventName = .init(initialValue: event.name)
        _eventDate = .init(initialValue: event.datetime)
        _eventCategory = .init(initialValue: event.category)
    }
    
    var body: some View {
        NavigationStack{
            // FORM
            Form{
                Section(
                    "Name"
                ) {
                    TextField(
                        "Event Name",
                        text: $eventName
                    )
                }
                
                Section(
                    "Image"
                ) {
                    
                    if let selectedImage {
                        selectedImage
                            .resizable()
                            .scaledToFit()
                            .frame(height: 200, alignment: .center)
                    }
                    
                    PhotosPicker(
                        selection: $eventImage,
                        matching: PHPickerFilter.images
                    ) {
                        Label(
                            "Select Event Image",
                            systemImage: "person.crop.circle"
                        )
                    }
                }
                
                Section(
                    "Time Detail's"
                ) {
                    DatePicker(
                        "Date",
                        selection: $eventDate
                    )
                }
                
                Section("Category") {
                    Picker("Category", selection: $eventCategory) {
                        ForEach(EventCategory.allCases, id: \.self) { category in
                            Label(category.rawValue, systemImage: category.systemImage)
                                .foregroundStyle(category.color)
                                .tag(category)
                        }
                    }
                }
            }
        }
        .toolbar {
            ToolbarItem(
                placement: ToolbarItemPlacement.topBarTrailing
            ) {
                Button {
                    self.event.name = eventName
                    self.event.datetime = eventDate
                    self.event.category = eventCategory
                    
                    /// Optnional save because the data already autoasaves
                    try? context.save()
                    dismiss()
                } label: {
                    Image(
                        systemName: "checkmark"
                    )
                    .frame(
                        width: 32,
                        height: 32
                    )
                    .background(
                        .ultraThinMaterial
                    )
                    .foregroundStyle(
                        .primary
                    )
                    .clipShape(
                        Circle()
                    )
                }
            }
            
            ToolbarItem(
                placement: ToolbarItemPlacement.topBarLeading
            ) {
                Button {
                    context.delete(event)
                    onDelete?()

                } label: {
                    Image(
                        systemName: "trash"
                    )
                    .frame(
                        width: 32,
                        height: 32
                    )
                    .background(
                        .ultraThinMaterial
                    )
                    .foregroundStyle(
                        .primary
                    )
                    .clipShape(
                        Circle()
                    )
                }
            }
            
            ToolbarItem(
                placement: ToolbarItemPlacement.principal
            ){
                Text(
                    "Edit Form"
                )
            }
        }
        .onChange(of: eventImage) {
            oldValue, newValue in
            Task {
                if let newValue {
                    if let data = try? await newValue.loadTransferable(type: Data.self){
                        event.photo = data
                        
                        if let uimage = UIImage(data: data) {
                            selectedImage = Image(uiImage: uimage )
                        }
                    }
                }
            }
        }
    }
}
