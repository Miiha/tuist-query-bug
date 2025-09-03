import SwiftUI
import ComposableArchitecture

public struct FeatureCView: View {
    let store: StoreOf<FeatureCReducer>
    
    public init(store: StoreOf<FeatureCReducer>) {
        self.store = store
    }
    
    public var body: some View {
        WithViewStore(store, observe: { $0 }) { viewStore in
            VStack(spacing: 20) {
                Text(viewStore.title)
                    .font(.title)
                    .fontWeight(.bold)
                
                Toggle("Active", isOn: viewStore.binding(
                    get: \.isActive,
                    send: FeatureCReducer.Action.toggleActive
                ))
                
                TextField("Title", text: viewStore.binding(
                    get: \.title,
                    send: FeatureCReducer.Action.updateTitle
                ))
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)
                
                Text("Feature C is \(viewStore.isActive ? "active" : "inactive")")
                    .foregroundColor(viewStore.isActive ? .green : .red)
            }
            .padding()
        }
    }
}

#Preview {
    FeatureCView(
        store: Store(initialState: FeatureCReducer.State()) {
            FeatureCReducer()
        }
    )
}
