//
//  ContactsViewModel.swift
//  iChat
//
//  Created by João Vitor on 28/10/25.
//

import Foundation
import Combine
import FirebaseFirestore

class ContactsViewModel: ObservableObject {
    @Published var contacts: [Contact] = []
    @Published var isLoading: Bool = false
    
    func getContacts() {
        isLoading = true
        contacts.removeAll()
        Firestore.firestore().collection("users")
            .getDocuments { querySnapshot, err in
                if let error = err {
                    print("Error ao buscar contato: \(error)")
                    self.isLoading = false
                    return
                }
                
                for document in querySnapshot!.documents {
                    print("ID \(document.documentID) \(document.data())")
                    self.contacts.append(Contact(
                        uuid: document.documentID,
                        name: document.data()["name"] as! String,
                        profileURL: document.data()["profileUrl"] as! String)
                    )
                }
                self.isLoading = false
            }
    }
}
