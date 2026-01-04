
import SwiftUI

struct TodoListView: View {
    @State private var todoItems: [TodoItem] = [
        TodoItem(name: "Buy groceries", description: "Milk, eggs, and bread", dueDate: Date()),
        TodoItem(name: "Walk the dog", description: "Take Fido to the park", dueDate: Date().addingTimeInterval(86400)),
        TodoItem(name: "Finish report", description: "Complete the Q3 sales report", dueDate: Date().addingTimeInterval(172800))
    ]
    @State private var completedItems: [TodoItem] = []
    @State private var showingAddTodoView = false

    var body: some View {
        NavigationView {
            Group {
                if todoItems.isEmpty {
                    Text("No active tasks! 🎉")
                        .foregroundColor(.gray)
                } else {
                    List {
                        ForEach(todoItems) { item in
                            HStack {
                                Button(action: {
                                    withAnimation {
                                        complete(item)
                                    }
                                }) {
                                    Image(systemName: "circle")
                                }
                                .buttonStyle(BorderlessButtonStyle())

                                VStack(alignment: .leading) {
                                    Text(item.name)
                                        .font(.headline)
                                    Text(item.description)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                    Text("Due: \(item.dueDate, formatter: .mediumDate)")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("To-Do List")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    NavigationLink(destination: CompletedTasksView(completedItems: $completedItems, todoItems: $todoItems)) {
                        Image(systemName: "list.bullet")
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddTodoView.toggle()
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddTodoView) {
                AddTodoView(todoItems: $todoItems)
            }
        }
    }

    private func complete(_ item: TodoItem) {
        if let index = todoItems.firstIndex(where: { $0.id == item.id }) {
            var completedItem = todoItems.remove(at: index)
            completedItem.isCompleted = true
            completedItems.append(completedItem)
        }
    }

}
