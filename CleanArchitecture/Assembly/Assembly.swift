//
//
//  Created by Oleg Konstantinov.
//

import Foundation


final class Assembly {
    static func createExampleOne() -> ExampleOneViewModel {
        let dataSource = GetRandomNumberByDoubleManager()
        let repo = GetRandomNumberByDoubleRepositoryImpl(dataSource: dataSource)
        let useCase = GetRandomNumberByDoubleUseCaseImpl(repository: repo)
        return ExampleOneViewModel(getRandomNumberByDoubleUseCase: useCase)
    }
    
    static func createExampleTwo() -> ExampleTwoViewModel {
        let saveNameDataSource = SaveNameToUserDefaultsManager()
        let saveNameRepo = SaveNameToUserDefaultsRepositoryImpl(dataSource: saveNameDataSource)
        let saveNameUseCase = SaveNameToUserDefaultsUseCaseImpl(repository: saveNameRepo)
        
        let getNameDataSource = GetNameFromUserDefaultsManager()
        let getNameRepo = GetNameFromUserDefaultsRepositoryImpl(dataSource: getNameDataSource)
        let getNameUseCase = GetNameFromUserDefaultsUseCaseImpl(repository: getNameRepo)
        return ExampleTwoViewModel(saveNameUseCase: saveNameUseCase, getNameUseCase: getNameUseCase)
    }
    
    static func createExampleThree() -> ExampleThreeViewModel {
        let dataSource = ToDoManager()
        let repository = ToDoRepositoryImpl(dataSource: dataSource)
        let useCase = ToDoUseCaseImpl(repository: repository)
        return ExampleThreeViewModel(useCase: useCase)
    }
}
