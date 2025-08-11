import ComposableArchitecture

@Reducer
struct TaskDetailFeature {
    @ObservableState
    struct State: Equatable {
        var task: TaskEntry
        var isEditing = false
    }

    enum Action {
        case delegate(Delegate)
        case editButtonTapped
        case saveButtonTapped
        case setTitle(String)
    }

    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .delegate:
                return .none

            case .editButtonTapped:
                state.isEditing = true
                return .none

            case .saveButtonTapped:
                state.isEditing = false
                return .run { [task = state.task] send in
                    await send(.delegate(.saveTask(task)))
                }

            case let .setTitle(title):
                guard state.isEditing else {
                    return .none
                }
                state.task.title = title
                return .none
            }
        }
    }
}

extension TaskDetailFeature.Action {
    @CasePathable
    enum Delegate: Equatable {
        case saveTask(TaskEntry)
    }
}
