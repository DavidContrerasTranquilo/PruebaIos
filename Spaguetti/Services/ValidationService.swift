//
//  ValidationService.swift
//  Spaguetti
//
//  Created by Mac on 3/12/25.
//

import Foundation

struct ValidationService: ValidationServiceProtocol {
 
    func isValidPhone(_ phone: String) -> Bool {
        let minLength = 6
        let digits = phone.compactMap { $0.isNumber ? $0 : nil }
        return digits.count >= minLength
    }

    func isValidEmail(_ email: String) -> Bool {
        let trimmed = email.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.contains("@"),
              trimmed.contains("."),
              !trimmed.contains(" "),
              trimmed.count >= 5 else {
            return false
        }
        return true
    }
}
