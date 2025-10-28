//
//  SignInViewModel.swift
//  iChat
//
//  Created by João Vitor on 25/10/25.
//

import Foundation
import Combine
import FirebaseAuth

class SignInViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var formInvalid = false
    @Published var alertText = ""
    @Published var isLoading = false
    
    func signIn() {
        isLoading = true
        
        Auth.auth().signIn(withEmail: email, password: password) { result, err in
            guard let user = result?.user, err == nil else {
                self.formInvalid = true
                self.alertText = err!.localizedDescription
                print(err)
                self.isLoading = false
                return
            }
            self.isLoading = false
            print("Usuario Logado \(user.uid)")
        }
    }
}
