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
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
