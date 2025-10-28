//
//  MessagesView.swift
//  iChat
//
//  Created by João Vitor on 28/10/25.
//

import Foundation
import SwiftUI

struct MessagesView: View {
    @StateObject var viewModel = MessagesViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                if viewModel.isLoding {
                    ProgressView()
                } else {
                    List(viewModel.contacts, id: \.self) { contact in
                        NavigationLink {
                            ChatView(contact: contact)
                        } label: {
                            ContactMessageRow(contact: contact)
                        }
                    }
                }
            }
            .onAppear {
                viewModel.getContacts()
            }
            .navigationTitle("Mensagens")
            .toolbar {
                ToolbarItem(
                    id: "contacts",
                    placement: ToolbarItemPlacement.navigationBarTrailing,
                    showsByDefault: true
                ) {
                    NavigationLink("Contatos", destination: ContactsView())
                }
                ToolbarItem(
                    id: "logout",
                    placement: ToolbarItemPlacement.navigationBarTrailing,
                    showsByDefault: true
                ) {
                    Button("Logout") {
                        viewModel.logout()
                    }
                }
            }
        }
    }
}

struct ContactMessageRow: View {
    let contact: Contact
    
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
            VStack(alignment: .leading) {
                Text(contact.name)
                Text(contact.lastMessage ?? "")
            }
            .padding(.leading, 4)
        }
    }
}

#Preview {
    MessagesView()
}
