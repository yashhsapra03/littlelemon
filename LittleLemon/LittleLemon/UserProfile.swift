import SwiftUI

struct UserProfile: View {
    
    @Environment(\.presentationMode) var presentation
    
    let firstName = UserDefaults.standard.string(forKey: kFirstName) ?? ""
    let lastName = UserDefaults.standard.string(forKey: kLastName) ?? ""
    let email = UserDefaults.standard.string(forKey: kEmail) ?? ""
    
    var body: some View {
        
        VStack(spacing: 20) {
          
            Text("Personal information")
                .font(.title)
                .bold()
                .padding(.top, 20)
            
            Image("profile-image-placeholder")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 120, height: 120)
                .clipShape(Circle())
                .padding(.bottom, 10)
            
            // Step 4: Display user information blocks
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("First Name:").bold()
                    Text(firstName)
                }
                HStack {
                    Text("Last Name:").bold()
                    Text(lastName)
                }
                HStack {
                    Text("Email:").bold()
                    Text(email)
                }
            }
            .font(.body)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal)
            
            Spacer()
                .frame(height: 20)
            

            Button(action: {

                UserDefaults.standard.set(false, forKey: kIsLoggedIn)
                
                self.presentation.wrappedValue.dismiss()
            }) {
                Text("Logout")
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            

            Spacer()
        }
    }
}

struct UserProfile_Previews: PreviewProvider {
    static var previews: some View {
        UserProfile()
    }
}
