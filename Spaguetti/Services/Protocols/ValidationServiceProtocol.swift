//
//  ValidationServiceProtocol.swift
//  Spaguetti
//
//  Created by Mac on 3/12/25.
//

protocol ValidationServiceProtocol {
 func isValidEmail(_ email: String) -> Bool
 func isValidPhone(_ phone: String) -> Bool
}
