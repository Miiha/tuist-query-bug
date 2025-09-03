import ComposableArchitecture

@Reducer
struct FeatureAReducer {
    @ObservableState
    struct State {

    }
}

public func featureA() {
    print("featureA")
    let store = Store(initialState: .init()) {
        FeatureAReducer()
    }
}
