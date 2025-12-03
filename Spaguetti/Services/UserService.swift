//
//  UserService.swift
//  Spaguetti
//
//  Created by Mac on 3/12/25.
//

import Foundation

final class UserService: UserServiceProtocol {
    private let session: URLSession
    private let baseURL: URL

    init(session: URLSession = .shared,
         baseURL: URL = URL(string: "https://jsonplaceholder.typicode.com")!) {
        self.session = session
        self.baseURL = baseURL
    }
    
    func fetchUsers() async throws -> [User] {
        let url = baseURL.appendingPathComponent("users")
        let (data, response) = try await session.data(from: url)

        if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
            throw URLError(.badServerResponse)
        }

        let users = try JSONDecoder().decode([User].self, from: data)
        return users
    }
}
