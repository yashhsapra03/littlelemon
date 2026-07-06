//
//  Home.swift
//  LittleLemon
//
//  Created by Yashh Sapra on 06/07/26.
//

import SwiftUI

struct Home: View {
    var body: some View {
        TabView {
            Tab("Menu",systemImage: "list.dash") {
                Menu()
            }
            
            Tab("Profile", systemImage: "square.and.pencil") {
                UserProfile()
            }
        
        }
    }
}

#Preview {
    Home()
}
