
import SwiftUI

struct TaskRowView: View {

    let task: TodoItem
    let onToggle: (Bool) -> Void

    var body: some View {

        Toggle(
            task.title,
            isOn: Binding(
                get: {
                    task.isCompleted
                },
                set: { newValue in
                    onToggle(newValue)
                }
            )
        )
    }
}
