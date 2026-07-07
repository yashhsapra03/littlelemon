//
//  Menu.swift
//  LittleLemon
//
//  Created by Yashh Sapra on 06/07/26.
//

import SwiftUI
internal import CoreData

struct Menu: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var searchTest = ""
    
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
            
            TextField("Search Menu",text: $searchTest)
                .padding()
            
            FetchedObjects(predicate: buildPredicate(),sortDescriptors: buildSortDescriptors()) { (dishes: [Dish]) in
                List {
                    ForEach(dishes, id: \.self) { dish in
                        HStack {
                            Text("\(dish.title ?? "") - \(dish.price ?? "")")
                            Spacer()
                            AsyncImage(url: URL(string: dish.image ?? "")) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .clipShape(.ellipse)
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 50, height: 50)
                        }
                    }
                }
            }
        }
        .onAppear {
            getMenuData()
        }
    }
    
    @MainActor func getMenuData() {
        PersistenceController.shared.clear()
        let urlString = "https://raw.githubusercontent.com/Meta-Mobile-Developer-PC/Working-With-Data-API/main/menu.json"
        
        let url = URL(string: urlString)!
        
        let request = URLRequest(url: url)
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            
            guard let data = data else { return }
            let decoder = JSONDecoder()
            
            Task { @MainActor in
                do {
                    let result = try decoder.decode(MenuList.self, from: data)
                    for item in result.menu {
                        let dish = Dish(context: viewContext)
                        
                        dish.title = item.title
                        dish.image = item.image
                        dish.price = item.price
                    }
                    
                    try? viewContext.save()
                } catch {
                    print("Data couldn't be decoded")
                }
            }
           
        }
        
        task.resume()
    }
    
    func buildSortDescriptors() -> [NSSortDescriptor] {
        return [NSSortDescriptor(key: "title", ascending: true,selector: #selector(NSString.localizedStandardCompare))]
    }
    
    func buildPredicate() -> NSPredicate {
        if searchTest.isEmpty {
            return NSPredicate(value: true)
        } else {
            return NSPredicate(format: "title CONTAINS[cd] %@",searchTest)
        }
    }
}

#Preview {
    Menu()
}
