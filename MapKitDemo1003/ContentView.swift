//
//  ContentView.swift
//  MapKitDemo1003 
//
//  Created by Ciro Andrea De Marco on 07/11/25.
//
import SwiftUI
import MapKit

struct ContentView: View {
    
   
        
    @State private var position = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 40.85, longitude: 14.27),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
    )
    
    
    @State private var isSheetPresented = true
    @State private var searchText = ""
    
    
    let bar = CLLocationCoordinate2D(latitude: 40.84798474870608, longitude: 14.287826012114767)
    let rom = CLLocationCoordinate2D(latitude: 40.83749100141047, longitude: 14.305909926464699)
    let ago = CLLocationCoordinate2D(latitude: 40.829113638636684, longitude: 14.314063842162215)
    let brippo = CLLocationCoordinate2D(latitude: 40.83158149889181, longitude: 14.312261397639608)
    let mayomayo = CLLocationCoordinate2D(latitude: 40.83902511317639, longitude: 14.300733823239458)
    let myshadom = CLLocationCoordinate2D(latitude: 40.84335548628415, longitude: 14.300647095493883)
    let parapapi = CLLocationCoordinate2D(latitude: 40.82759108288115, longitude: 14.316540671293177)
    let maggio = CLLocationCoordinate2D(latitude: 40.83863105032616, longitude: 14.300919486042751)
    
  
    var body: some View {
        ZStack {
            Map(position: $position) {
                Marker("Bar Vela", systemImage: "cup.and.saucer.fill", coordinate: bar)
                Marker("Bar Uni", systemImage: "cup.and.saucer.fill", coordinate: rom)
                Marker("Bar Sorriso", systemImage: "cup.and.saucer.fill", coordinate: ago)
                Marker("Bar Alexander", systemImage: "cup.and.saucer.fill", coordinate: brippo)
                Marker("Swamy Cafè", systemImage: "cup.and.saucer.fill", coordinate: mayomayo)
                Marker("Bar Mariposa", systemImage: "cup.and.saucer.fill", coordinate: myshadom)
                Marker("Bar Lume", systemImage: "cup.and.saucer.fill", coordinate: parapapi)
                Marker("Bar Trotta", systemImage: "cup.and.saucer.fill", coordinate: maggio)
            }
            .mapControls {
                MapCompass()
                MapUserLocationButton()
            }
            .mapStyle(.standard)
        }
        
        .sheet(isPresented: $isSheetPresented) {
            VStack(spacing: 16) {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    
                    TextField("Cerca un luogo...", text: $searchText)
                        .textFieldStyle(PlainTextFieldStyle())
                        .padding(8)
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding(.top, 10)
            .presentationDetents([.medium, .fraction(0.3)])
        }
    }
}

#Preview {
    ContentView()
}


import SwiftUI


 

#Preview {
    ContentView()
}
