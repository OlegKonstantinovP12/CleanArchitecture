//
//
//  Created by Oleg Konstantinov.
//

import Foundation

final class GetRandomNumberByDoubleRepositoryImpl: GetRandomNumberByDoubleRepository {
    private let dataSource: GetRandomNumberByDoubleDataSource
    init(dataSource: GetRandomNumberByDoubleDataSource) {
        self.dataSource = dataSource
    }
    
    func generateNumberAndDouble() -> RandomNumberEntity {
        dataSource.generateNumberAndDouble()
    }
    
    
}
