//
//  ContentView.swift
//  I am Rich
//
//  Created by next on 24/09/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack{
        Color(.systemGreen)
            .ignoresSafeArea()
            HStack{
            VStack {
                Text("Hello, world!")
                .font(.system(size: 50))
                .fontWeight(.heavy)
                .foregroundColor(.red)
                    .padding()
                Image("diamond")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 200, height: 200, alignment: .center)
                
                
                
                
            }
                VStack {
                    Text("First")
                    Text("Second")
                    Text("Third")
                }
                VStack(alignment: .leading, spacing: 20) {
                    Text("Title")
                        .font(.largeTitle)
                    Text("Subtitle")
                        .font(.subheadline)
                }
                VStack {
                    Image(systemName: "star.fill")
                    Text("Favorite")
                }
                .padding()
                .background(Color.yellow)
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
