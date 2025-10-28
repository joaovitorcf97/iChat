//
//  MessagesViewModel.swift
//  iChat
//
//  Created by João Vitor on 28/10/25.
//

import Foundation
import Combine
import FirebaseAuth
import FirebaseFirestore

class MessagesViewModel: ObservableObject {
    @Published var isLoding = false
    @Published var contacts: [Contact] = []
    
    func getContacts() {
        isLoding = true
        let fromId = Auth.auth().currentUser!.uid
        
        Firestore.firestore().collection("last-messages")
            .document(fromId)
            .collection("contacts")
            .addSnapshotListener { snapshot, error in
                if let changes = snapshot?.documentChanges {
                    for doc in changes {
                        if doc.type == .added {
                            let document = doc.document
                            
                            self.contacts.removeAll()
                            self.contacts.append(Contact(
                                uuid: document.documentID,
                                name: document.data()["username"] as! String,
                                profileURL: document.data()["photoUrl"] as! String,
                                lastMessage: document.data()["lastMessage"] as? String ?? "",
                                timestamp: document.data()["timestamp"] as? UInt ?? 0)
                            )
                        }
                    }
                    self.isLoding = false
                }
            }
    }
    
    func logout() {
        try? Auth.auth().signOut()
    }
}
