
import SwiftUI

struct TaskProgressCard: View {

    let completedCount: Int
    let totalCount: Int

    private var remainingCount: Int {
        totalCount - completedCount
    }

    private var progress: Double {
        totalCount == 0
            ? 0
            : Double(completedCount) / Double(totalCount)
    }

    var body: some View {

        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text("Today's Progress")
                    .font(.headline)

                Spacer()

                Text("\(Int(progress * 100))%")
                    .fontWeight(.bold)
                    .foregroundStyle(.blue)
            }

            Text("\(completedCount) of \(totalCount) tasks completed")
                .font(.title2)
                .fontWeight(.bold)

            ProgressView(value: progress)
                .tint(.blue)

            HStack {
                Text("\(completedCount) completed")
                    .foregroundStyle(.green)

                Spacer()

                Text("\(remainingCount) remaining")
                    .foregroundStyle(.secondary)
            }
            .font(.caption)
        }
        .padding()
        .background(Color.blue.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal)
    }
}
