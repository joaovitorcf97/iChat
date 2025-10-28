//
//  ContentView.swift
//  iChat
//
//  Created by João Vitor on 25/10/25.
//

import SwiftUI

struct SignView: View {
    @StateObject var viewModel = SignInViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                Image("chat_logo")
                    .resizable()
                    .scaledToFit()
                    .padding()
                
                TextField("E-mail", text: $viewModel.email)
                    .autocapitalization(.none)
                    .disableAutocorrection(false)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(24.0)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24.0)
                            .strokeBorder(Color(UIColor.separator), style: StrokeStyle(lineWidth: 1.0))
                    )
                    .padding(.bottom, 8)
                
                SecureField("Senha", text: $viewModel.password)
                    .autocapitalization(.none)
                    .disableAutocorrection(false)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(24.0)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24.0)
                            .strokeBorder(Color(UIColor.separator), style: StrokeStyle(lineWidth: 1.0))
                    )
                    .padding(.bottom, 16)
                
                if viewModel.isLoading {
                    ProgressView()
                        .padding()
                } else {
                    Button {
                        viewModel.signIn()
                    } label: {
                        Text("Login")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color("GreenColor"))
                            .foregroundStyle(Color.white)
                            .cornerRadius(24.0)
                    }
                    .alert(isPresented: $viewModel.formInvalid) {
                        Alert(title: Text(viewModel.alertText))
                    }
                }
                
                
                Divider()
                    .padding()
                
                NavigationLink(
                    destination: SignUpView(),
                    label: {
                        Text("Não tem uma conta? Clique aqui")
                            .foregroundStyle(Color.black)
                    }
                )
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.horizontal, 32)
            .background(Color.init(red: 240 / 255, green: 231 / 255, blue: 210 / 255))
            .navigationTitle("Login")
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    SignView()
}
