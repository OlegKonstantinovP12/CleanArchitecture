//
//
//  Created by Oleg Konstantinov.
//

import Foundation

final class GetRandomNumberByDoubleManager: GetRandomNumberByDoubleDataSource {
    func generateNumberAndDouble() -> RandomNumberEntity {
        let randomNumber = Int.random(in: 0...100)
        return RandomNumberEntity(randomNumber: randomNumber, doubleNumber: randomNumber * 2)
    }
    
    
}
