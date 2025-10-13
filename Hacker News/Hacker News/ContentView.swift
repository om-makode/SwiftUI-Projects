//
//  ContentView.swift
//  Hacker News
//
//  Created by next on 25/09/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView{
            List(posts){ post in
                
                Text(post.title)
            }
            .navigationBarTitle("Hacker News")
        }
    
        }
        
    }


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}


struct Post: Identifiable{
    let id: String
    let title: String
}

let posts = [
    Post(id: "1", title: "Hello"),
    Post(id: "2", title: "Hii"),
    Post(id: "3", title: "Hello")
]
