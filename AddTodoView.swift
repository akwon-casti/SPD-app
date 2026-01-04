
import SwiftUI

struct AddTodoView: View {
    @Binding var todoItems: [TodoItem]
    @Environment(\.dismiss) var dismiss

    @State private var name: String = ""
    @State private var description: String = ""
    @State private var dueDate: Date = Date()

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Task Details")) {
                    TextField("Name", text: $name)
                    TextField("Description", text: $description)
                    DatePicker("Due Date", selection: $dueDate, displayedComponents: .date)
                }
            }
            .navigationTitle("Add New Task")
            .navigationBarItems(
                leading: Button("Cancel") {
                    dismiss()
                },
                trailing: Button("Save") {
                    let newItem = TodoItem(name: name, description: description, dueDate: dueDate)
                    todoItems.append(newItem)
                    dismiss()
                }
                .disabled(name.isEmpty)
            )
        }
    }
}
