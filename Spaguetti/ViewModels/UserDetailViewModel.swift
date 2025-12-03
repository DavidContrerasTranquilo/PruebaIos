//
//  UserDetailViewModel.swift
//  Spaguetti
//
//  Created by Mac on 3/12/25.
//

import Foundation
import SwiftUI
import Observation

@Observable
final class UserDetailViewModel {
    let user: User
    private let validation: ValidationServiceProtocol
    init(user: User, validation: ValidationServiceProtocol) {
        self.user = user
        self.validation = validation
    }

    var isEmailValid: Bool {
        validation.isValidEmail(user.email)
    }

    var nameTitle: String { "Nombre:" }
    var emailTitle: String { "Email:" }
    var phoneTitle: String { "Teléfono:" }

    var nameText: String { user.name }
    var emailText: String { user.email }
    var phoneText: String { user.phone }

    var emailColor: Color {
        isEmailValid ? .primary : .red
    }
}

