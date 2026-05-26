//
//  DetailForm.swift
//  Cohort Events
//
//  Created by Owen Limantoro on 11/03/26.
//

import PhotosUI
import SwiftUI

struct DetailForm: View {
    @Environment(\.dismiss) var dismiss

    @State var eventItem: Event

    var body: some View {
        NavigationStack {
            GeometryReader { geo in
                let isLarge: Bool = geo.size.height > 300

                Group {
                    if isLarge {
                        largeView
                    } else {
                        compactView
                    }
                }
                .animation(.easeInOut(duration: 0.2), value: isLarge)

            }
        }
    }

    var largeView: some View {
        VStack {
            if let data = eventItem.photo, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 320, height: 320)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .shadow(color: .black.opacity(0.2), radius: 12, x: 0, y: 8)
            } else {
                Image(.gunungPayung)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 320, height: 320)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .shadow(color: .black.opacity(0.2), radius: 12, x: 0, y: 8)
            }

            Text(eventItem.name)
                .font(.largeTitle.bold())

            Divider()

            VStack(alignment: .leading, spacing: 12) {

                HStack {
                    Image(systemName: "calendar")
                        .foregroundStyle(.secondary)

                    Text(eventItem.datetime, style: .date)
                }

                HStack {
                    Image(systemName: "clock")
                        .foregroundStyle(.secondary)

                    Text(eventItem.datetime, style: .time)
                }
            }
            .font(.title3)

            Spacer()

            // Join Button
            Button {
                print("Join pressed")
            } label: {
                Text("Join Event")
                    .frame(maxWidth: 250)
                    .padding()
                    .background(.blue)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
            }

            Spacer()
        }
        .padding(40)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    EditForm(event: eventItem) {
                        dismiss()
                    }
                } label: {
                    Image(systemName: "pencil")
                        .frame(width: 32, height: 32)
                        .background(.ultraThinMaterial)
                        .foregroundStyle(.primary)
                        .clipShape(Circle())
                }
            }

            ToolbarItem(placement: .principal) {
                Text("Event's Detail")
            }
        }
    }

    var compactView: some View {
        VStack {
            HStack(spacing: 30) {

                if let data = eventItem.photo, let uiImage = UIImage(data: data)
                {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 150, height: 150)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .shadow(
                            color: .black.opacity(0.2),
                            radius: 10,
                            x: 0,
                            y: 5
                        )
                } else {
                    Image(.gunungPayung)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 150, height: 150)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .shadow(
                            color: .black.opacity(0.2),
                            radius: 12,
                            x: 0,
                            y: 8
                        )
                }

                VStack(alignment: .leading) {
                    Text(eventItem.name)
                        .font(Font.title.bold())

                    VStack(alignment: .leading, spacing: 8) {
                        // Date
                        HStack(spacing: 8) {
                            Image(systemName: "calendar")
                                .foregroundStyle(.secondary)
                            Text(eventItem.datetime, style: Text.DateStyle.date)
                        }
                        .font(.subheadline)

                        // Time
                        HStack(spacing: 8) {
                            Image(systemName: "clock")
                                .foregroundStyle(.secondary)
                            Text(eventItem.datetime, style: Text.DateStyle.time)
                        }
                        .font(.subheadline)
                    }
                }
            }

            Spacer()
        }
        .padding(.horizontal, 16)
        .toolbar {
            ToolbarItem(placement: ToolbarItemPlacement.topBarTrailing) {
                NavigationLink {
                    EditForm(event: eventItem) {
                        dismiss()
                    }
                } label: {
                    Image(systemName: "pencil")
                        .frame(width: 32, height: 32)
                        .background(.ultraThinMaterial)
                        .foregroundStyle(.primary)
                        .clipShape(Circle())
                }
            }

            //                ToolbarItem(placement: ToolbarItemPlacement.topBarLeading) {
            //                    Button {
            //                        dismiss()
            //                    } label: {
            //                        Image(systemName: "xmark")
            //                            .frame(width: 32, height: 32)
            //                            .background(Material.ultraThinMaterial)
            //                            .foregroundStyle(.primary)
            //                            .clipShape(Circle())
            //                    }
            //                }
            //
            
            ToolbarItem(placement: ToolbarItemPlacement.principal) {
                Text("Event's Detail")
            }
        }
    }
}
