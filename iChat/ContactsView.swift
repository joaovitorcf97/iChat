//
//  ContactsView.swift
//  iChat
//
//  Created by João Vitor on 28/10/25.
//

import Foundation
import SwiftUI

struct ContactsView: View {
    @StateObject var viewModel = ContactsViewModel()

    var body: some View {
        VStack {
            if viewModel.isLoading {
                ProgressView()
            } else {
                List(viewModel.contacts, id: \.self) { contact in
                    NavigationLink {
                        ChatView(contact: contact)
                    } label: {
                        ContactRow(contact: contact)
                    }
                    
                }
            }
        }
        .onAppear {
            viewModel.getContacts()
        }
    }
}

struct ContactRow: View {
    var contact: Contact
    
    var body: some View {
        HStack {
            AsyncImage(url: URL(string: contact.profileURL)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 48,height: 48)
                        .clipShape(Circle())
                case .failure(_):
                        Image(systemName: "photo")
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 48, height: 48)
            Text(contact.name)
        }
    }
}

#Preview {
    ContactsView()
}
