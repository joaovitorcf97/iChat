//
//  SignUpViewModel.swift
//  iChat
//
//  Created by João Vitor on 26/10/25.
//

import Foundation
import Combine
import FirebaseAuth
import FirebaseStorage
import FirebaseFirestore

class SignUpViewModel: ObservableObject {
    @Published var name = ""
    @Published var email = ""
    @Published var password = ""
    @Published var image = UIImage()
    @Published var formInvalid = false
    @Published var alertText = ""
    
    @Published var isLoading = false
    
    func signUp() {
        isLoading = true
        print("nome: \(name), E-mail: \(email), Senha: \(password)")
        
        Auth.auth().createUser(withEmail: email, password: password) { result, err in
            guard let user = result?.user,  err == nil else {
                self.formInvalid = true
                self.alertText = err!.localizedDescription
                print(err)
                self.isLoading = false
                return
            }
            self.isLoading = false
            print("Usuario criado \(user.uid)")
            
            self.uploadPhoto()
        }
    }
    
    private func uploadPhoto() {
        let filename = UUID().uuidString
        
        guard let data = image.jpegData(compressionQuality: 0.2) else { return }
        
        let newMetadata = StorageMetadata()
        newMetadata.contentType = "image/jpeg"
        
        let ref = Storage.storage().reference(withPath: "/images/\(filename).jpg")
        
        ref.putData(data, metadata: newMetadata) { metadata, err in
            ref.downloadURL { url, error in
                self.isLoading = false
                guard let url = url else { return }
                print("Foto criada \(url)")
                self.createUser(photoURL: url)
            }
        }
    }
    
    private func createUser(photoURL: URL) {
        let id = Auth.auth().currentUser!.uid
        
        Firestore.firestore().collection("users")
            .document(id)
            .setData([
                "name": name,
                "uuid": id,
                "profileUrl": photoURL.absoluteString
            ]) { err in
                self.isLoading = false
                if err != nil {
                    print(err!.localizedDescription)
                    return
                }
            }
    }
}
