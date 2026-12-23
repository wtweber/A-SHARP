//
//  NewManualFlightView.swift
//  A-SHARP
//
//  Created by William Weber on 12/23/26.
//

import SwiftUI

struct NewManualFlightView: View {
    
    @State var date: Date = Date.now
    @State var flightNumber: String = ""
    @State var flightType: FlightType = .airline
    
    @State var aOut: Date = Date(timeIntervalSinceReferenceDate: 0)
    @State var aOff: Date = Date(timeIntervalSinceReferenceDate: 0)
    @State var aOn: Date = Date(timeIntervalSinceReferenceDate: 0)
    @State var aIn: Date = Date(timeIntervalSinceReferenceDate: 0)
    
    @State var seat: Seat = Seat.capt
    @State var role: Role = Role.pf
    
    @State var origin: String = ""
    @State var destination: String = ""
    
    var body: some View {
        Form {
            Section {
                HStack {
                    Text("Flight number")
                    TextField("Flight number", text: $flightNumber)
                        .multilineTextAlignment(.trailing)
                }
                DatePicker("Zulu Date",
                           selection: $date,
                           in: ...Date.now,
                           displayedComponents: .date)
            } header: {
                Text("Flight Info")
            }
            Section {
                HStack {
                    Text("Origin")
                }
                HStack {
                    Text("Destination")
                }
            } header: {
                Text("Route")
            }
            Section {
                Picker("Type", selection: $flightType) {
                    Text("Airlines").tag(FlightType.airline)
                    Text("Military").tag(FlightType.military)
                    Text("GA").tag(FlightType.generalAviation)
                }.pickerStyle(.segmented)
                if flightType == .airline {
                    AirlineTimes(aOut: $aOut, aOff: $aOff, aOn: $aOn, aIn: $aIn)
                }
                if flightType == .military {
                    MilitaryTimes(aOut: $aOut, aIn: $aIn)
                }
            } header: {
                Text("Times")
            }
            Section {
                Picker("Seat", selection: $seat) {
                    Text(flightType == .military ? Seat.capt.milTitle : Seat.capt.airlineTitle).tag(Seat.capt)
                    Text(flightType == .military ? Seat.fo.milTitle : Seat.fo.airlineTitle).tag(Seat.fo)
                }.pickerStyle(.segmented)
                Picker("Role", selection: $role) {
                    Text("Pilot Flying").tag(Role.pf)
                    Text("Pilot Monitoring").tag(Role.pm)
                }.pickerStyle(.segmented)
                
            }
        }
    }
}

#Preview {
    NewManualFlightView()
}

struct AirlineTimes: View {
    @Binding var aOut: Date
    @Binding var aOff: Date
    @Binding var aOn: Date
    @Binding var aIn: Date
    
    var body: some View {
        Section {
            GMTPicker(date: $aOut, title: "Out")
            GMTPicker(date: $aOff, title: "Off")
            GMTPicker(date: $aOn, title: "On")
            GMTPicker(date: $aIn, title: "In")
        }
    }
}

struct MilitaryTimes: View {
    @Binding var aOut: Date
    @Binding var aIn: Date
    
    var body: some View {
        Section {
            GMTPicker(date: $aOut, title: "Takeoff")
            GMTPicker(date: $aIn, title: "Land")
        }
    }
}


struct GMTPicker: View {
    @Binding var date: Date
    @State var title: String
    
    var body: some View {
        HStack {
            Text(title)
            Spacer()
            DatePicker("", selection: $date,
                       in: ...Date.now,
                       displayedComponents: .hourAndMinute)
            .environment(\.timeZone, TimeZone(secondsFromGMT: 0)!)
            .environment(\.locale, Locale(identifier: "en_GB"))
        }
    }
}
