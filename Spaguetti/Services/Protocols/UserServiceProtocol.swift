//
//  UserServiceProtocol.swift
//  Spaguetti
//
//  Created by Mac on 3/12/25.
//

protocol UserServiceProtocol {
    func fetchUsers() async throws -> [User]
}
