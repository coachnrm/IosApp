//
//  ContentView.swift
//  IosApp
//
//  Created by My Heart on 23/4/2569 BE.
//

import SwiftUI

struct ContentView: View {
    @State private var taskCount: Int = 0
    var body: some View {
        VStack {
            Text("Task Tracker")
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("Stay organzied in 2026")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Text("Example")
                .padding()
                .background(Color.blue)
            Text(" You have completed \(taskCount)")
            
            Button("Add Task"){
                taskCount += 1
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
