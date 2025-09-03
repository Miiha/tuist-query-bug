import SwiftUI
import FeatureA
import FeatureB

struct ContentView: View {
    init() {
        featureA()
        featureB()
    }

    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
