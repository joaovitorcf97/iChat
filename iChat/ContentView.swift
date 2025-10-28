//
//  ContentView.swift
//  iChat
//
//  Created by João Vitor on 28/10/25.
//

import Foundation
import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = ContentViewModel()
    
    var body: some View {
        ZStack {
            if viewModel.isLogged {
                MessagesView()
            } else {
                SignView()
            }
        }
        .onAppear {
            viewModel.onAppear()
        }
    }
}

#Preview {
    ContentView()
}

