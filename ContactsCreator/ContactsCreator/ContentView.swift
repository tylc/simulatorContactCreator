//
//  ContentView.swift
//  ContactsCreator
//
//  Created by Enric Herce on 29/10/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ContactViewModel()
    var body: some View {
        VStack {
            Text("Let's create 100 contacts")
        }
        .padding()
        Button("Create") {
            viewModel.createContacts(count: 100)
        }
    }
}

#Preview {
    ContentView()
}
