import ComposableArchitecture
import SwiftUI

struct TaskDetailView: View {
    let store: StoreOf<TaskDetailFeature>

    var body: some View {
        Form {}
            .navigationTitle(Text(store.task.title))
    }
}

#Preview {
    NavigationStack {
        TaskDetailView(
            store: Store(
                initialState: TaskDetailFeature.State(
                    task: TaskEntry(id: UUID(), title: "Write Unit Tests", isCompleted: false),
                ),
            ) {
                TaskDetailFeature()
            },
        )
    }
}
