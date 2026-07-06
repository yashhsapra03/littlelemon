//
//  Menu.swift
//  LittleLemon
//
//  Created by Yashh Sapra on 06/07/26.
//

import SwiftUI

struct Menu: View {
    var body: some View {
        VStack{
            Text("Little Lemon")
                .font(.largeTitle)
                .bold()
                .foregroundColor(.yellow)
            
            Text("Chicago")
                .font(.title2)
            
            Text("A cozy Mediterranean restaurant serving authentic, fresh flavors.")
                .font(.body)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            List {
                
            }
        }
    }
}

#Preview {
    Menu()
}
