
import Foundation

struct TodoItem: Identifiable {
    let id = UUID()
    var name: String
    var description: String
    var dueDate: Date
    var isCompleted: Bool = false
}
