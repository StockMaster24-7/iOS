//
//  ContentView.swift
//  BeatTheStock
//
//  Created by Modestas Rimeikis on 26/10/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        LoginView(authenticationClient: .live)
    }
}

#Preview {
    ContentView()
}
