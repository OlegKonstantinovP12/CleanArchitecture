//
//
//  Created by Oleg Konstantinov.
//

import Foundation

protocol SaveNameToUserDefaultsUseCase {
    func execute(name: String)
}

final class SaveNameToUserDefaultsUseCaseImpl: SaveNameToUserDefaultsUseCase {
    private let repository: SaveNameToUserDefaultsRepository
    init(repository: SaveNameToUserDefaultsRepository) {
        self.repository = repository
    }
    
    func execute(name: String) {
        repository.saveName(name: name)
    }
    
}
