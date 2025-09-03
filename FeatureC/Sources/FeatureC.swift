import ComposableArchitecture

@Reducer
public struct FeatureCReducer {
    @ObservableState
    public struct State: Equatable {
        public var title: String = "Feature C_"
        public var isActive: Bool = false
        
        public init(title: String = "Feature C", isActive: Bool = false) {
            self.title = title
            self.isActive = isActive
        }
    }
    
    public enum Action {
        case toggleActive
        case updateTitle(String)
    }
    
    public init() {}
    
    public var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .toggleActive:
                state.isActive.toggle()
                return .none
            case let .updateTitle(newTitle):
                state.title = newTitle
                return .none
            }
        }
    }
}

public func featureC() {
    print("featureC")
    let store = Store(initialState: .init()) {
        FeatureCReducer()
    }
}

public func getFeatureCState() -> FeatureCReducer.State {
    return FeatureCReducer.State()
}
