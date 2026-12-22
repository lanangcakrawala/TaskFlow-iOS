
import SwiftUI

struct ContentView: View {

    // MARK: - State

    @State private var newTaskTitle = ""

    @State private var tasks: [TodoItem] = [
        TodoItem(title: "Learn Swift", isCompleted: true),
        TodoItem(title: "Understand SwiftUI"),
        TodoItem(title: "Build my first iOS app"),
        TodoItem(title: "FINPRO PSD")
    ]

    // MARK: - Computed Properties

    private var completedCount: Int {
        tasks.filter { $0.isCompleted }.count
    }

    // MARK: - Functions

    private func addTask() {

        let title = newTaskTitle.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !title.isEmpty else { return }

        tasks.append(TodoItem(title: title))
        newTaskTitle = ""
    }

    private func deleteTask(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }

    private func toggleTask(id: UUID, isCompleted: Bool) {

        guard let index = tasks.firstIndex(
            where: { $0.id == id }
        ) else {
            return
        }

        tasks[index].isCompleted = isCompleted
    }

    // MARK: - Main View

    var body: some View {

        NavigationStack {

            VStack(spacing: 16) {

                // Progress Dashboard

                TaskProgressCard(
                    completedCount: completedCount,
                    totalCount: tasks.count
                )

                // Input Section

                HStack {

                    TextField(
                        "Enter a new task",
                        text: $newTaskTitle
                    )

                    Button(action: addTask) {

                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .disabled(
                        newTaskTitle.trimmingCharacters(
                            in: .whitespacesAndNewlines
                        ).isEmpty
                    )
                }
                .padding(.horizontal)

                // Task List

                List {

                    ForEach(tasks) { task in

                        TaskRowView(task: task) { newValue in

                            toggleTask(
                                id: task.id,
                                isCompleted: newValue
                            )
                        }
                    }
                    .onDelete(perform: deleteTask)
                }
                .listStyle(.insetGrouped)

                // Completion Message

                if !tasks.isEmpty && completedCount == tasks.count {

                    Label(
                        "All tasks completed! Great job!",
                        systemImage: "checkmark.seal.fill"
                    )
                    .font(.subheadline)
                    .foregroundStyle(.green)
                    .padding(.bottom, 8)
                }
            }
            .navigationTitle("My Tasks")
        }
    }
}

#Preview {
    ContentView()
}
