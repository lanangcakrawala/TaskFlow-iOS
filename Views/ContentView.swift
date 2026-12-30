
import SwiftUI

struct ContentView: View {

    // MARK: - ViewModel

    @State private var viewModel = TaskViewModel()

    // MARK: - UI State

    @State private var newTaskTitle = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                // Progress Dashboard
                TaskProgressCard(
                    completedCount: viewModel.completedCount,
                    totalCount: viewModel.totalCount
                )

                // Add Task Section
                HStack {
                    TextField("Enter a new task", text: $newTaskTitle)
                        .textFieldStyle(.roundedBorder)

                    Button {
                        viewModel.addTask(title: newTaskTitle)
                        newTaskTitle = ""
                    } label: {
                        Image(systemName: "plus")
                            .font(.headline)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(
                        newTaskTitle.trimmingCharacters(
                            in: .whitespacesAndNewlines
                        ).isEmpty
                    )
                }

                // Task List
                List {
                    ForEach(viewModel.tasks) { task in
                        TaskRowView(task: task) { newValue in
                            viewModel.toggleTask(
                                id: task.id,
                                isCompleted: newValue
                            )
                        }
                    }
                    .onDelete(perform: viewModel.deleteTasks)
                }

                // Completion Message
                if viewModel.totalCount > 0 &&
                    viewModel.completedCount == viewModel.totalCount {
                    Label(
                        "All tasks completed!",
                        systemImage: "checkmark.circle.fill"
                    )
                    .foregroundStyle(.green)
                    .font(.headline)
                }
            }
            .padding()
            .navigationTitle("TaskFlow")
        }
    }
}

#Preview {
    ContentView()
}

