//
//
//  Created by Oleg Konstantinov.
//

import Foundation


final class ToDoRepositoryImpl: ToDoRepository {
    
    private let dataSource: ToDoDataSource
    init(dataSource: ToDoDataSource) {
        self.dataSource = dataSource
    }
    
    func createToDo(description: String, isCompleted: Bool) -> ToDoEntity {
        dataSource.createToDo(description: description, isCompleted: isCompleted)
    }
    
    func getToDos() -> [ToDoEntity] {
        dataSource.getToDos()
    }
    
    func updateToDo(id: String, description: String) {
        dataSource.updateToDo(id: id, description: description)
    }
    
    func deleteTodo(todo: ToDoEntity) {
        dataSource.deleteTodo(todo: todo)
    }
}
