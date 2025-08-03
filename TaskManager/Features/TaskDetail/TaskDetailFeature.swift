import ComposableArchitecture

@Reducer
struct TaskDetailFeature {
    @ObservableState
    struct State: Equatable {
        let task: TaskEntry
    }

    enum Action {}

    var body: some ReducerOf<Self> {
        Reduce { _, action in
            switch action {}
        }
    }
}
