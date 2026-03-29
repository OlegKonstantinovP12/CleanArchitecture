//
//
//  Created by Oleg Konstantinov.
//

import SwiftUI

struct ExampleThree: View {
    @StateObject var viewModel = Assembly.createExampleThree()
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            TextField("Новая задача", text: $viewModel.textfield)
                .onSubmit {
                    viewModel.createToDo()
                    viewModel.getToDos()
                }
            VStack {
                List {
                    ForEach($viewModel.todos) { $todo in
                        TextField("", text: $todo.description)
                            .onSubmit {
                                viewModel.updateTextfield(id: todo.id, description: todo.description)
                                viewModel.getToDos()
                            }
                    }
                    .onDelete { indexSet in
                        for index in indexSet {
                            viewModel.deleteToDo(todo: viewModel.todos[index])
                            viewModel.getToDos()
                        }
                        
                    }
                }
                .listStyle(.plain)
            }
            Spacer()
            Button {
                viewModel.createToDo()
                viewModel.getToDos()
            } label: {
                Text("Добавить")
            }

            
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 10)
    }
}
#Preview {
    @Previewable @StateObject var viewModel = Assembly.createExampleThree()
    ExampleThree(viewModel: viewModel)
}

