//
//  ExampleOne.swift
//  CleanArchitecture
//
//  Created by Oleg Konstantinov on 27.03.2026.
//

import SwiftUI

struct ExampleOne: View {
    @StateObject var viewModel = Assembly.createExampleOne()
    var body: some View {
        VStack {
            
            Text("\(viewModel.number)")
            Text("\(viewModel.doubleNumber)")
            Button {
                viewModel.getNumber()
            } label: {
                Text("Get random number by 2")
            }

        }
        .padding()
    }
}

#Preview {
    ExampleOne()
}
