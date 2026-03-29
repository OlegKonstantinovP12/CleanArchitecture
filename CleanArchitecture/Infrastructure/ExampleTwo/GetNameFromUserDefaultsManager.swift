//
//
//  Created by Oleg Konstantinov.
//

import Foundation

final class GetNameFromUserDefaultsManager: GetNameFromUserDefaultsDataSource {
    
    func getName() -> String {
        UserDefaults.standard.string(forKey: KeyType.name.returnValue) ?? ""
    }
}
