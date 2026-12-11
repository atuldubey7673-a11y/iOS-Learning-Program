import SwiftUI
import Playgrounds
struct IconTitle:ViewModifier{
    func body(content: Content) -> some View {
        content
            .font(.largeTitle)
            .foregroundStyle(.black)
            .padding()
            .background(.blue)
            .clipShape(.rect(cornerRadius:100))
            
    }
}

struct ContentView: View {
    var body: some View {
        
          
        
        
        
        
        Image("Image 1")
            
            .modifier(IconTitle())
            .clipShape(.circle)
    }
}


#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
