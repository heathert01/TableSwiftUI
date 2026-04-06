//
//  ContentView.swift
//  TableSwiftUI
//
//  Created by Tran, Heather on 3/25/26.
//

import SwiftUI
import MapKit
let data = [
    Item(name: "Ollie's Market", neighborhood: "Downtown San Marcos", category: "Market", desc: "This grocery store offers delicious locally grown produce that know's your name. Ollie's also offers lunches and cafe drinks such as matcha and cold brew.", lat: 29.885143132408277, long: -97.93865914053377, imageName: "ollie2"),
    Item(name: "PhoTran88", neighborhood: "The Square", category:"Asian", desc: "Family owned Vietnamese restraunt known for it's pho, banh mi, and other Vietnamese and Chinese dishes.", lat: 29.88367326750851, long: -97.94005766936121, imageName: "pho"),
  Item(name: "Loli's", neighborhood: "Aquarena",category:"Mexican", desc: "Loli's Cafe is known for their Best of Hays County breakfast and lunch tacos", lat: 29.8929662909963, long: -97.92116120256394, imageName: "loli"),
  Item(name: "The Pita Shop", neighborhood: "Old Ranch Road",category:"Mediterranean", desc: "Mediterranean restaurant known for their fresh ingredients, pitas, and gyros. ", lat: 29.898802793264224, long: -97.97087547372863, imageName: "pita"),
  Item(name: "Thai Thai", neighborhood: "Thrope",category:"Asian",desc: "Known for authenic Thai and Chinese cuisine, best known for their pad thai and curry.", lat: 29.886498812096693, long: -97.92480438906969, imageName: "thai")
]
  struct Item: Identifiable {
      let id = UUID()
      let name: String
      let neighborhood: String
      let category: String
      let desc: String
      let lat: Double
      let long: Double
      let imageName: String
  }


struct ContentView: View {
    let category = ["All"] + Array(Set(data.map { $0.category })).sorted()
    @State private var selectedCategory = "All"

    var filteredData: [Item] {
        if selectedCategory == "All" {
            return data
        } else {
            return data.filter { $0.category == selectedCategory }
        }
    }
    @State private var region = MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 29.88367326750851, longitude: -97.94005766936121), span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.20))
    
    var body: some View {
        NavigationView {
        VStack {
            Picker("Category", selection: $selectedCategory) {
                ForEach(category, id: \.self) { category in
                Text(category).tag(category)
            }
            }
            .pickerStyle(.menu)

            List(filteredData, id: \.name) { item in
                NavigationLink(destination: DetailView(item: item)) {
                HStack {
                    Image(item.imageName)
                        .resizable()
                        .frame(width: 50, height: 50)
                        .cornerRadius(10)
                    VStack(alignment: .leading) {
                        Text(item.name)
                            .font(.headline)
                            Text(item.neighborhood)
                            .font(.subheadline)
                         } // end internal VStack
                     } // end HStack
            } //end NavigationView

                 } // end List
            
            Map(coordinateRegion: $region, annotationItems: data) { item in
                          MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: item.lat, longitude: item.long)) {
                              Image(systemName: "mappin.circle.fill")
                                  .foregroundColor(.red)
                                  .font(.title)
                                  .overlay(
                                      Text(item.name)
                                          .font(.subheadline)
                                          .foregroundColor(.black)
                                          .fixedSize(horizontal: true, vertical: false)
                                          .offset(y: 25)
                                  )
                          }
                      } // end map
                      .frame(height: 300)
                      .padding(.bottom, -30)
                      
             } // end VStack
                .listStyle(PlainListStyle())
                .font(.system(size: 50))
                .navigationTitle("San Marcos Locals")
            
          } // end NavigationView
    }// end body
} //end content view



struct DetailView: View {
    @State private var region: MKCoordinateRegion
      
      init(item: Item) {
          self.item = item
          _region = State(initialValue: MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: item.lat, longitude: item.long), span: MKCoordinateSpan(latitudeDelta: 0.20, longitudeDelta: 0.20)))
      }
       let item: Item
               
       var body: some View {
           VStack {
               Image(item.imageName)
                   .resizable()
                   .aspectRatio(contentMode: .fit)
                   .frame(maxWidth: 200)
    
               Text("Description: \(item.desc)")
                   .font(.subheadline)
                   .padding(10)
               Text("Neighborhood: \(item.neighborhood)")
                   .font(.subheadline)
                   .frame(maxWidth: .infinity, alignment: .leading)
                   .padding(10)
               
               
               Map(coordinateRegion: $region, annotationItems: [item]) { item in
                  MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: item.lat, longitude: item.long)) {
                      Image(systemName: "mappin.circle.fill")
                          .foregroundColor(.red)
                          .font(.title)
                          .overlay(
                              Text(item.name)
                                  .font(.subheadline)
                                  .foregroundColor(.black)
                                  .fixedSize(horizontal: true, vertical: false)
                                  .offset(y: 25)
                          )
                  }
              } // end Map
                  .frame(height: 300)
                  .padding(.bottom, -60)
                   } // end VStack
                    .navigationTitle(item.name)
                    Spacer()
        } // end body
     } // end DetailView
   

#Preview {
    ContentView()
}
