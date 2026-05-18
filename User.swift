//
//  User.swift
//

import Foundation

struct User: Identifiable, Codable {
    let id: UUID
    var name: String
    var email: String
    var passwordHash: String

    init(id: UUID = UUID(), name: String, email: String, passwordHash: String = "") {
        self.id = id
        self.name = name
        self.email = email
        self.passwordHash = passwordHash
    }
}
