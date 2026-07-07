//
//  Home.swift
//  LittleLemon
//
//  Created by Yashh Sapra on 06/07/26.
//

import SwiftUI
internal import CoreData

struct Home: View {
    let persistence = PersistenceController.shared
    var body: some View {
        TabView {
            Menu()
                .tabItem {
                    Label("Menu", systemImage: "list.dash")
                }

            UserProfile()
                .tabItem {
                    Label("Profile", systemImage: "square.and.pencil")
                }
        }
        .environment(\.managedObjectContext, persistence.container.viewContext)
    }
}

#Preview {
    Home()
}
