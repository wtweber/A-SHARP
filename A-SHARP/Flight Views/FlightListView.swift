//
//  FlightListView.swift
//  A-SHARP
//
//  Created by Will Weber on 9/15/26.
//

import SwiftUI
import SwiftData



struct FlightListView: View {
    @Environment(\.dismiss) private var dismiss
    
    @Query(sort: \Flight.actualOut, order: .reverse)
    var flights: [Flight]
    
    @Binding var navigationPath: [SelectedItem]
    @State var showNewSheet: Bool = false
    @State var showFlightAware: Bool = false
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            VStack(spacing: 0) {
                HStack {
                    Text("Flights")
                        .font(.system(size: 34, weight: .bold, design: .default))
                    Spacer()
                    Menu {
                        Button { showNewSheet.toggle()
                        } label: {
                            Label("New Flight", systemImage: "plus")
                        }
                        Button { showFlightAware.toggle()
                        } label: {
                            Label("Flight Aware Lookup", systemImage: "magnifyingglass")
                        }
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 17, weight: .semibold))
                            .padding(5)
                    }
                    .buttonStyle(.primaryRoundButton)
                }
                .padding(.top, 25)
                .padding(.bottom, 5)
                .padding([.horizontal])
                .background(Color.viewBackground)
                List(flights) { flight in
                    NavigationLink(value: SelectedItem.flight(item: flight)) {
                        FlightRowView(flight: flight)
                    }
                    .listRowBackground(Color.viewBackground)
                }
                .navigationDestination(for: SelectedItem.self) { item in
                    if case .flight(let flight) = item {
                        FlightDetailView(flight: flight).onDisappear { navigationPath = [] }
                    }
                }
                .scrollContentBackground(.hidden)
                .background(Color.viewBackground)
                .listStyle(.inset)
            }
            
            .toolbar(.hidden, for: .navigationBar)
            .sheet(isPresented: $showFlightAware) {
                NavigationStack {
                    NewFlightAwareFlightView()
                        .navigationTitle("Flight Aware Lookup")
                        .toolbar {
                            ToolbarItem(placement: .navigationBarTrailing) {
                                Button {
                                    showNewSheet = false
                                } label: {
                                    Image(systemName: "xmark")
                                }
                            }
                        }
                }
            }
            .sheet(isPresented: $showNewSheet) {
                NavigationStack {
                    NewManualFlightView()
                        .navigationTitle("New Flight")
                        .toolbar {
                            ToolbarItem(placement: .navigationBarTrailing) {
                                Button {
                                    showNewSheet = false
                                } label: {
                                    Image(systemName: "xmark")
                                }
                            }
                        }
                }
            }
        }
    }
}


enum NewFlightType: ExpressibleByBooleanLiteral {
    case manual
    case flightAware
    case none
    
    init(booleanLiteral value: Bool) {
        self = value ? .manual : .none
    }
    
}
