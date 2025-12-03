//
//  UserListViewModel.swift
//  Spaguetti
//
//  Created by Mac on 3/12/25.
//

import Foundation
import Observation

@Observable
final class UserListViewModel {

    var users: [User] = []
    var filteredUsers: [User] = []
    var isLoading = false
    var errorMessage = ""
    var showError = false
    var searchText = "" {
        didSet { applySearch() }
    }
    var selectedUser: User?
    var showUserDetail = false

  
    private let service: UserServiceProtocol
    private let validation: ValidationServiceProtocol

    init(service: UserServiceProtocol,
         validation: ValidationServiceProtocol) {
        self.service = service
        self.validation = validation
    }

    convenience init() {
        self.init(service: UserService(), validation: ValidationService())
    }

    func loadUsers() async {
        isLoading = true
        errorMessage = ""
        showError = false
        do {
            let fetchedUsers = try await service.fetchUsers()

            let processed = fetchedUsers.map { user in
                if !validation.isValidEmail(user.email) {
                    print("Email inválido para usuario: \(user.name)")
                }
                if !validation.isValidPhone(user.phone) {
                    print("Teléfono inválido para usuario: \(user.name)")
                }
                return user
            }

            users = processed
            applySearch()

           
            let userCount = users.count
            let validEmails = users.filter { validation.isValidEmail($0.email) }.count
            print("Cargados \(userCount) usuarios, \(validEmails) con emails válidos")
        } catch {
            errorMessage = "Error al cargar usuarios: \(error.localizedDescription)"
            showError = true
        }
        isLoading = false
    }

    func selectUser(_ user: User) {
        selectedUser = user
        showUserDetail = true

        
        if validation.isValidEmail(user.email) && validation.isValidPhone(user.phone) {
            print("Usuario válido seleccionado: \(user.name)")
        }
    }

    private func applySearch() {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            filteredUsers = users
            return
        }
        let query = searchText.lowercased()
        filteredUsers = users.filter { user in
            user.name.lowercased().contains(query) ||
            user.email.lowercased().contains(query)
        }
    }

    
   
    func reload() async {
        await loadUsers()
        let validUsers = users.filter { validation.isValidEmail($0.email) }
        print("Usuarios válidos: \(validUsers.count)")
    }
}

