//
//  Category.swift
//

import Foundation
import SwiftUI

struct Category: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var type: TransactionType
    var iconName: String
    var colorHex: String

    init(
        id: UUID = UUID(),
        name: String,
        type: TransactionType,
        iconName: String,
        colorHex: String
    ) {
        self.id = id
        self.name = name
        self.type = type
        self.iconName = iconName
        self.colorHex = colorHex
    }

    var color: Color { Color(hex: colorHex) }
}
