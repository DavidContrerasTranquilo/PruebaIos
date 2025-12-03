//
//  SpaguettiApp.swift
//  Spaguetti
//
//  Created by Mac on 2.12.25.
//

import SwiftUI

@main
struct SpaguettiApp: App {
    private let userService: UserServiceProtocol = UserService()
    private let validationService: ValidationServiceProtocol = ValidationService()

    var body: some Scene {
        WindowGroup {
            ContentView(userService: userService,
                        validationService: validationService)
        }
    }
}

