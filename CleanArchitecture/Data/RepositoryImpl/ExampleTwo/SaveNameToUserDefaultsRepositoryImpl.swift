//
//
//  Created by Oleg Konstantinov.
//

import Foundation

final class SaveNameToUserDefaultsRepositoryImpl: SaveNameToUserDefaultsRepository {
    private let dataSource: SaveNameToUserDefaultsDataSource
    init(dataSource: SaveNameToUserDefaultsDataSource) {
        self.dataSource = dataSource
    }
    
    func saveName(name: String) {
        dataSource.saveName(name: name)
    }
}
