//
//  ExampleOneViewModel.swift
//  CleanArchitecture
//
//  Created by Oleg Konstantinov on 27.03.2026.
//

import Foundation
import Combine

final class ExampleOneViewModel: ObservableObject {
    @Published var number: Int = 0
    @Published var doubleNumber: Int = 0
    private let getRandomNumberByDoubleUseCase: GetRandomNumberByDoubleUseCase
    
    init(getRandomNumberByDoubleUseCase: GetRandomNumberByDoubleUseCase) {
        self.getRandomNumberByDoubleUseCase = getRandomNumberByDoubleUseCase
    }
    
    func getNumber() {
        let random = getRandomNumberByDoubleUseCase.execute()
        self.number = random.randomNumber
        self.doubleNumber = random.doubleNumber
    }
}
