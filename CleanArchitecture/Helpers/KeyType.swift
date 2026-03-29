//
//
//  Created by Oleg Konstantinov.
//

import Foundation

enum KeyType {
    case name
    
    var returnValue: String {
        switch self {
        case .name:
            return "name"
        }
    }
}
