//
//
//  Created by Oleg Konstantinov.
//

import Foundation


final class SaveNameToUserDefaultsManager: SaveNameToUserDefaultsDataSource {
    func saveName(name: String) {
        if name != "" {
            UserDefaults.standard.set(name, forKey: KeyType.name.returnValue)
        }
    }
}
