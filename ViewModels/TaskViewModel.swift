
import Foundation
import Observation

@Observable
class TaskViewModel {

    // MARK: - Task Data

    var tasks: [TodoItem] = [
        TodoItem(title: "Learn Swift", isCompleted: true),
        TodoItem(title: "Understand SwiftUI"),
        TodoItem(title: "Build my first iOS app"),
        TodoItem(title: "FINPRO PSD")
    ]

    // MARK: - Progress Calculation

    var completedCount: Int {
        tasks.filter { $0.isCompleted }.count
    }

    var totalCount: Int {
        tasks.count
    }

    var remainingCount: Int {
        totalCount - completedCount
    }

    var progress: Double {
        guard totalCount > 0 else { return 0 }
        return Double(completedCount) / Double(totalCount)
    }

    // MARK: - Task Operations

    func addTask(title: String) {
        let trimmedTitle = title.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedTitle.isEmpty else { return }

        let newTask = TodoItem(title: trimmedTitle)
        tasks.append(newTask)
    }

    func toggleTask(id: UUID, isCompleted: Bool) {
        guard let index = tasks.firstIndex(
            where: { $0.id == id }
        ) else {
            return
        }

        tasks[index].isCompleted = isCompleted
    }

    func deleteTasks(at offsets: IndexSet) {
        let idsToDelete = offsets.map { tasks[$0].id }

        tasks.removeAll { task in
            idsToDelete.contains(task.id)
        }
    }
}
