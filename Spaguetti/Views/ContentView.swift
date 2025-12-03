//
//  ContentView.swift
//  Spaguetti
//
//  Created by Mac on 3/12/25.
//
import SwiftUI
import Foundation

struct ContentView: View {
    @State private var viewModel: UserListViewModel

    init(userService: UserServiceProtocol = UserService(),
         validationService: ValidationServiceProtocol = ValidationService()) {
        _viewModel = State(initialValue: UserListViewModel(service: userService,
                                                           validation: validationService))
    }

    var body: some View {
        NavigationView {
            VStack {
                TextField("Buscar usuarios...", text: $viewModel.searchText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                if viewModel.isLoading {
                    ProgressView("Cargando usuarios...")
                        .padding()
                } else {
                    List(viewModel.filteredUsers, id: \.id) { user in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(user.name)
                                .font(.headline)
                                .foregroundColor(.primary)
                            Text(user.email)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            Text(user.phone)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 2)
                        .onTapGesture {
                            viewModel.selectUser(user)
                        }
                    }
                }

                Spacer()

                Button(action: {
                    Task { await viewModel.reload() }
                }) {
                    Text("Recargar Usuarios")
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(8)
                }
                .padding()
            }
            .navigationTitle("Lista de Usuarios")
            .task {
                await viewModel.loadUsers()
            }
            .alert("Error", isPresented: $viewModel.showError) {
                Button("OK") { }
            } message: {
                Text(viewModel.errorMessage)
            }
            .sheet(isPresented: $viewModel.showUserDetail) {
                if let user = viewModel.selectedUser {
                    UserDetailView(user: user, validationService: ValidationService())
                }
            }
        }
    }
}

