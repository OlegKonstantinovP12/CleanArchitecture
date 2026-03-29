//
//
//  Created by Oleg Konstantinov.
//

import Foundation

protocol GetNameFromUserDefaultsUseCase {
    func execute() -> String
}

final class GetNameFromUserDefaultsUseCaseImpl: GetNameFromUserDefaultsUseCase {
    private let repository: GetNameFromUserDefaultsRepository
    init(repository: GetNameFromUserDefaultsRepository) {
        self.repository = repository
    }
    
    func execute() -> String {
        repository.getName()
    }
    
    
}
