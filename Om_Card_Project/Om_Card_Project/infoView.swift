//
//  infoView.swift
//  Om_Card_Project
//
//  Created by next on 25/09/25.
//

import SwiftUI

struct infoView: View {
    
    let text : String
    let image : String
    var body: some View {
        ZStack{
            
            RoundedRectangle(cornerRadius: 30)
                .fill(Color.white)
                .frame( height: 60, alignment: .center)
                .shadow(color: .gray, radius: 6, x: 0, y: 6)
            HStack{
                Image(systemName: image)
                    .foregroundColor(.green)
                Text(text)
            }
        }
        .padding(.top)
    }
}

struct infoView_Previews: PreviewProvider {
    static var previews: some View {
        infoView(text: "Hello", image: "phone.fill")
            .previewLayout(.sizeThatFits)
    }
}
