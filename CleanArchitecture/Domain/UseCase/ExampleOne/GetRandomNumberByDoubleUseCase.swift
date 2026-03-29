//
//  GetRandomNumberByDoubleUseCase.swift
//  CleanArchitecture
//
//  Created by Oleg Konstantinov on 27.03.2026.
//

import Foundation

protocol GetRandomNumberByDoubleUseCase {
    func execute() -> RandomNumberEntity
}


final class GetRandomNumberByDoubleUseCaseImpl: GetRandomNumberByDoubleUseCase {
    private let repository: GetRandomNumberByDoubleRepository
    
    init(repository: GetRandomNumberByDoubleRepository) {
        self.repository = repository
    }
    
    func execute() -> RandomNumberEntity {
        repository.generateNumberAndDouble()
    }
}
