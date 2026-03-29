//
//
//  Created by Oleg Konstantinov.
//

import Foundation
import Combine

final class ExampleTwoViewModel: ObservableObject {
    @Published var textfield: String = ""
    @Published var nameField: String = ""
    
    private let saveNameUseCase: SaveNameToUserDefaultsUseCase
    private let getNameUseCase: GetNameFromUserDefaultsUseCase
    init(saveNameUseCase: SaveNameToUserDefaultsUseCase, getNameUseCase: GetNameFromUserDefaultsUseCase) {
        self.saveNameUseCase = saveNameUseCase
        self.getNameUseCase = getNameUseCase
    }
    
    func saveName() {
        saveNameUseCase.execute(name: textfield)
    }
    func getName() {
        self.nameField = getNameUseCase.execute()
    }
}
