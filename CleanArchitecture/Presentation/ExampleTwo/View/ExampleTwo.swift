//
//
//  Created by Oleg Konstantinov.
//

import SwiftUI

struct ExampleTwo: View {
    @StateObject var viewModel = Assembly.createExampleTwo()
    var body: some View {
        VStack() {
            Spacer()
            Text(viewModel.nameField)
            TextField("Введите имя", text: $viewModel.textfield)
                .textFieldStyle(.roundedBorder)
            Spacer()
            Button {
                viewModel.saveName()
                viewModel.getName()
            } label: {
                Text("Save name")
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 10)
        .onAppear {
            viewModel.getName()
        }
        

    }
}
#Preview {
    ExampleTwo()
}
