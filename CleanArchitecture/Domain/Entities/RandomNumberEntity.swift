//
//  RandomNumberEntity.swift
//  CleanArchitecture
//
//  Created by Oleg Konstantinov on 27.03.2026.
//

import Foundation


struct RandomNumberEntity: Identifiable {
    var id: String { UUID().uuidString }
    let randomNumber: Int
    let doubleNumber: Int
}
