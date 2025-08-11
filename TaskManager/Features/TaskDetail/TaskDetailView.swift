import ComposableArchitecture
import SwiftUI

struct TaskDetailView: View {
    @Bindable var store: StoreOf<TaskDetailFeature>

    var body: some View {
        Form {
            TextField("Title", text: $store.task.title.sending(\.setTitle))
                .disabled(!store.isEditing)
        }
        .toolbar { toolbarContent }
    }

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem {
            if store.isEditing {
                saveButton
            } else {
                editButton
            }
        }
    }

    private var saveButton: some View {
        Button("Save") {
            store.send(.saveButtonTapped)
        }
    }

    private var editButton: some View {
        Button("Edit") {
            store.send(.editButtonTapped)
        }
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
