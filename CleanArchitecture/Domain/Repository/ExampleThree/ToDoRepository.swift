//
//
//  Created by Oleg Konstantinov.
//

import Foundation

protocol ToDoRepository {
    func createToDo(description: String, isCompleted: Bool) -> ToDoEntity
    func getToDos() -> [ToDoEntity]
    func updateToDo(id: String, description: String)
    func deleteTodo(todo: ToDoEntity)
}
