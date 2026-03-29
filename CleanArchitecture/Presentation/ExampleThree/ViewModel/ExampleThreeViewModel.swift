//
//
//  Created by Oleg Konstantinov.
//

import Foundation
import Combine

final class ExampleThreeViewModel: ObservableObject {
    @Published var todos: [ToDoEntity] = []
    @Published var textfield: String = ""
    
    private let useCase: ToDoUseCase
    init(useCase: ToDoUseCase) {
        self.useCase = useCase
    }
    
    func getToDos() {
        todos = useCase.read()
    }
    
    func createToDo() {
        if !textfield.isEmpty {
            let _ = useCase.create(description: textfield, isCompleted: false)
            textfield = ""
        }
    }
    
    func updateTextfield(id: String, description: String) {
        useCase.update(id: id, description: description)
    }
    
    func deleteToDo(todo: ToDoEntity) {
        useCase.delete(todo: todo)
    }
}
