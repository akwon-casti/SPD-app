
import SwiftUI

struct CompletedTasksView: View {
    @Binding var completedItems: [TodoItem]
    @Binding var todoItems: [TodoItem]

    var body: some View {
        Group {
            if completedItems.isEmpty {
                Text("No completed tasks yet.")
                    .foregroundColor(.gray)
            } else {
                List {
                    ForEach(completedItems) { item in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(item.name)
                                    .font(.headline)
                                    .strikethrough()
                                Text(item.description)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                Text("Completed on: \(item.dueDate, formatter: .mediumDate)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Button(action: {
                                restore(item)
                            }) {
                                Image(systemName: "arrow.uturn.backward.circle")
                            }
                            .buttonStyle(BorderlessButtonStyle())
                        }
                    }
                }
            }
        }
        .navigationTitle("Completed Tasks")
    }

    private func restore(_ item: TodoItem) {
        if let index = completedItems.firstIndex(where: { $0.id == item.id }) {
            var restoredItem = completedItems.remove(at: index)
            restoredItem.isCompleted = false
            todoItems.append(restoredItem)
        }
    }

}
