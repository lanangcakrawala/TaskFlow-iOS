
import SwiftUI
import SwiftData

struct ContentView: View {

    // MARK: - SwiftData

    @Environment(\.modelContext) private var modelContext
    @Query private var tasks: [TodoItem]

    // MARK: - ViewModel

    @State private var viewModel = TaskViewModel()

    // MARK: - UI State

    @State private var newTaskTitle = ""

    // MARK: - Computed Properties

    private var completedCount: Int {
        tasks.filter { $0.isCompleted }.count
    }

    private var totalCount: Int {
        tasks.count
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                // Progress Dashboard
                TaskProgressCard(
                    completedCount: completedCount,
                    totalCount: totalCount
                )

                // Add Task Section
                HStack {
                    TextField(
                        "Enter a new task",
                        text: $newTaskTitle
                    )
                    .textFieldStyle(.roundedBorder)

                    Button {
                        viewModel.addTask(
                            title: newTaskTitle,
                            context: modelContext
                        )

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
                    ForEach(tasks) { task in
                        TaskRowView(task: task) { newValue in
                            viewModel.toggleTask(
                                task: task,
                                isCompleted: newValue
                            )
                        }
                    }
                    .onDelete { offsets in
                        viewModel.deleteTasks(
                            at: offsets,
                            from: tasks,
                            context: modelContext
                        )
                    }
                }

                // Completion Message
                if totalCount > 0 &&
                    completedCount == totalCount {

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
        .modelContainer(for: TodoItem.self, inMemory: true)
}
