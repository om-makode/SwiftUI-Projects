//
//  ContentView.swift
//  Simple Navigation Project
//
//  Created by next on 25/09/25.
//

import SwiftUI


struct ContentView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("Home Page")
                    .font(.largeTitle)

                // 👇 Tapping this moves to SecondView
                NavigationLink("Go to Google Page", destination: SecondView())
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .navigationTitle("First Page")
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
