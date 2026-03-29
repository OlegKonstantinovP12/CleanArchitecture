//
//
//  Created by Oleg Konstantinov.
//

import Foundation

protocol ToDoUseCase {
    func create(description: String, isCompleted: Bool) -> ToDoEntity
    func read() -> [ToDoEntity]
    func update(id: String, description: String)
    func delete(todo: ToDoEntity)
}

final class ToDoUseCaseImpl: ToDoUseCase {
    private let repository: ToDoRepository
    init(repository: ToDoRepository) {
        self.repository = repository
    }
    
    func create(description: String, isCompleted: Bool) -> ToDoEntity {
        repository.createToDo(description: description, isCompleted: isCompleted)
    }
    
    func read() -> [ToDoEntity] {
        repository.getToDos()
    }
    
    func update(id: String, description: String) {
        repository.updateToDo(id: id, description: description)
    }
    
    func delete(todo: ToDoEntity) {
        repository.deleteTodo(todo: todo)
    }
}
