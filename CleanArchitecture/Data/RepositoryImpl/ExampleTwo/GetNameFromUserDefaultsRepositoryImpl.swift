//
//
//  Created by Oleg Konstantinov.
//

import Foundation

final class GetNameFromUserDefaultsRepositoryImpl: GetNameFromUserDefaultsRepository {
    
    private let dataSource: GetNameFromUserDefaultsDataSource
    init(dataSource: GetNameFromUserDefaultsDataSource) {
        self.dataSource = dataSource
    }
    
    func getName() -> String {
        dataSource.getName()
    }
    
    
}
