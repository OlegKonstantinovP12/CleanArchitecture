//
//
//  Created by Oleg Konstantinov.
//

import Foundation

struct ToDoEntity: Identifiable {
    var id: String = UUID().uuidString
    var description: String
    var isCompleted: Bool
}

