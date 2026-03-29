//
//
//  Created by Oleg Konstantinov.
//

import SwiftUI

struct CustomTabView: View {
    
    var body: some View {
        TabView {
            Tab("Пример 1", systemImage: "1.circle.fill") {
                ExampleOne()
            }
            Tab("Пример 2", systemImage: "2.circle.fill") {
                ExampleTwo()
            }
            Tab("Пример 3", systemImage: "3.circle.fill") {
                ExampleThree()
            }
        }
    }
}


