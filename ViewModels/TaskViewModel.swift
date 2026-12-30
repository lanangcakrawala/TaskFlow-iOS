
import Foundation
import Observation
import SwiftData

@Observable
class TaskViewModel {

    // MARK: - Task Operations

    func addTask(title: String, context: ModelContext) {
        let trimmedTitle = title.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedTitle.isEmpty else { return }

        let newTask = TodoItem(title: trimmedTitle)
        context.insert(newTask)
    }

    func toggleTask(task: TodoItem, isCompleted: Bool) {
        task.isCompleted = isCompleted
    }

    func deleteTasks(
        at offsets: IndexSet,
        from tasks: [TodoItem],
        context: ModelContext
    ) {
        for index in offsets {
            context.delete(tasks[index])
        }
    }
}
