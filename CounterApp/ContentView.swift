//
//  ContentView.swift
//  CounterApp
//
//  Created by Paul Baty on 12/8/26.
//

import SwiftUI

struct ContentView: View {
    @State private var count = 0
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Count: \(count)")
                .font(.largeTitle)
                .bold()
            
            Button("Increment") {
                count += 1
            }
            .buttonStyle(.borderedProminent)
            Text("Hello, world!")
                .padding()
                .background(Color.yellow, in: RoundedRectangle(cornerRadius: 8.0))
            Text("The time is now.")
                .padding()
                .background(Color.teal, in: RoundedRectangle(cornerRadius: 8.0))
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
