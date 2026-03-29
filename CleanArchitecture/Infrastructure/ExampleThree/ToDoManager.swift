//
//
//  Created by Oleg Konstantinov.
//

import Foundation

final class ToDoManager: ToDoDataSource {
    private var todos: [ToDoEntity] = []
    func createToDo(description: String, isCompleted: Bool) -> ToDoEntity {
        let todo = ToDoEntity(description: description, isCompleted: isCompleted)
        todos.append(todo)
        return todo
    }
    
    func getToDos() -> [ToDoEntity] {
        return todos
    }
    
    func updateToDo(id: String, description: String) {
        if let index = todos.firstIndex(where: { $0.id == id }) {
            todos[index].description = description
        }
    }
    
    func deleteTodo(todo: ToDoEntity) {
        if let index = todos.firstIndex(where: {$0.id == todo.id }) {
            todos.remove(at: index)
        }
    }
}
