//
//  SettingsView.swift
//  A-SHARP
//
//  Created by William Weber on 12/17/26.
//

import SwiftUI
import SwiftData
import UniformTypeIdentifiers

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    
    @State private var showExporter = false
    @State private var document: JSONFile?
    
    var body: some View {
        List {
            Button {
                let encoder = JSONEncoder()
                encoder.outputFormatting = .prettyPrinted       // Makes output human-readable
                encoder.keyEncodingStrategy = .convertToSnakeCase // Converts firstName -> first_name
                encoder.dateEncodingStrategy = .iso8601         // Formats Date as ISO-8601 string
                
                do {
                    let descriptor = FetchDescriptor<Flight>(
                        predicate: #Predicate<Flight> { $0.faFlightId != nil },
                        sortBy: [SortDescriptor(\.scheduledOut, order: .reverse)]
                    )
                    let faFlightsResponce = FlightAwareRawResponce(fromFlights: try modelContext.fetch(descriptor))
                    document = JSONFile(data: try encoder.encode(faFlightsResponce))
                    showExporter = true
                } catch {
                    print("Error with load")
                }
            } label: {
                Text("Backup Flight Aware Data")
            }
            Button {
                let encoder = JSONEncoder()
                encoder.outputFormatting = .prettyPrinted       // Makes output human-readable
                encoder.keyEncodingStrategy = .convertToSnakeCase // Converts firstName -> first_name
                encoder.dateEncodingStrategy = .iso8601         // Formats Date as ISO-8601 string
                
                do {
                    let descriptor = FetchDescriptor<Flight>(
                        sortBy: [SortDescriptor(\.scheduledOut, order: .reverse)]
                    )
                    let faFlightsResponce = FlightAwareRawResponce(fromFlights: try modelContext.fetch(descriptor))
                    document = JSONFile(data: try encoder.encode(faFlightsResponce))
                    showExporter = true
                } catch {
                    print("Error with load")
                }
            } label: {
                Text("Backup all flights")
            }
            .fileExporter(
                isPresented: $showExporter,
                document: document,
                contentType: .json,
                defaultFilename: "flights.json"
            ) { result in
                switch result {
                case .success(let url): print("Saved to \(url.path)")
                case .failure(let error): print("Save failed: \(error)")
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
