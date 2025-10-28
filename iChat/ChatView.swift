//
//  ChatView.swift
//  iChat
//
//  Created by João Vitor on 28/10/25.
//

import SwiftUI

struct ChatView: View {
    let contact: Contact
    
    @StateObject var viewModel = ChatViewModel()
    
    var body: some View {
        VStack {
            ScrollView(showsIndicators: false) {
                ForEach(viewModel.messages, id: \.self) { message in
                    MessageRow(message: message)
                }
                .padding()
            }
            
            Spacer()
            
            HStack {
                TextField("Mensagem...", text: $viewModel.text)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(24.0)
                    .overlay {
                        RoundedRectangle(cornerRadius: 24.0)
                            .strokeBorder(Color(uiColor: .separator), style: StrokeStyle(lineWidth: 1.0))
                    }
                
                Button {
                    viewModel.sendMessage(contact: contact)
                } label: {
                    Image(systemName: "paperplane.fill")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(width: 54, height: 54)
                        .background(Color("GreenColor"))
                        .clipShape(Circle())
                        .shadow(radius: 2)
                }
                .disabled(viewModel.text.isEmpty)
            }
            .padding()
        }
        .navigationTitle(contact.name)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            viewModel.onAppear(contact: contact)
        }
    }
}

struct MessageRow: View {
    let message: Message
    
    var body: some View {
        
        Text(message.text)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Color(white: 0.95))
            .cornerRadius(24.0)
            .frame(maxWidth: .infinity, alignment: message.isMe ? .trailing : .leading)
            .lineLimit(nil)
            .padding(.leading, message.isMe ? 50 : 0)
            .padding(.trailing, message.isMe ? 0: 50)
            .padding(.vertical, 2)
    }
}

#Preview {
    ChatView(contact: Contact(uuid: UUID().uuidString, name: "Teste", profileURL: ""))
}
