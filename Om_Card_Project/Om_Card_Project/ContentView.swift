//
//  ContentView.swift
//  Om_Card_Project
//
//  Created by next on 24/09/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack{
            
            LinearGradient(gradient: Gradient(colors: [Color.blue, Color.white]), startPoint: .topLeading, endPoint: /*@START_MENU_TOKEN@*/.trailing/*@END_MENU_TOKEN@*/)
            .ignoresSafeArea()
    VStack{
        Image("next")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 200, height: 200, alignment: .center)
            
        Text("Next Education")
            .foregroundColor(.black)
            .font(Font.custom("Tangerine-Bold", size: 60))
            
        Text("Transforming Education")
            .font(.system(size: 20))
        
        infoView(text: "Toll-free: 1800-200-5566", image: "phone.fill")
        infoView(text: "Email: info@nexteducation.in ", image: "envelope.fill")
        
    }
            }
    
        }
        
    }

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView().previewDevice(PreviewDevice(rawValue: "iPhone 11"))
    }
}


