//
//  Onboarding.swift
//  LittleLemon
//
//  Created by Yashh Sapra on 06/07/26.
//

import SwiftUI

let kFirstName = "first_name_key"
let kLastName = "last_name_key"
let kEmail = "email_key"
let kIsLoggedIn = "kIsLoggedIn"

struct Onboarding: View {
    
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var loggedIn = false
    
    var body: some View {
        NavigationStack {
            VStack {
               
                List{
                    Text("Let's get started")
                        .font(.title)
                        .bold()
                        .padding(.bottom, 20)
                    
                    TextField("First Name", text: $firstName)
                    TextField("Last Name", text: $lastName)
                    TextField("Email", text: $email)
                    
                    Button(action: {
                        
                        if !firstName.isEmpty && !lastName.isEmpty && !email.isEmpty {
                            
                            if email.contains("@") && email.contains(".") {
                                
                                UserDefaults.standard.set(firstName, forKey: "first_name_key")
                                UserDefaults.standard.set(lastName, forKey: "last_name_key")
                                UserDefaults.standard.set(email, forKey: "email_key")
                                UserDefaults.standard.set(true, forKey: "kIsLoggedIn")
                                
                                print("Registration Successfull")
                                
                                loggedIn = true
                                
                            } else {
                                print("Invalid email")
                            }
                        }
                        else {
                            print("Please fill all details")
                        }
                    }) {
                        Text("Register").bold()
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.blue)
                            .cornerRadius(15)
                    }
                }
                
            }
        }
        .onAppear {
            if UserDefaults.standard.bool(forKey: "kIsLoggedIn") {
                loggedIn = true
            }
        }
        .navigationDestination(isPresented: $loggedIn) {
            Home()
        }
    }
}

#Preview {
    Onboarding()
}
