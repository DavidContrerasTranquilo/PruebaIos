//
//  UserDetailView.swift
//  Spaguetti
//
//  Created by Mac on 3/12/25.
//

import SwiftUI
import Foundation

struct UserDetailView: View {
    @State private var viewModel: UserDetailViewModel
    @Environment(\.dismiss) private var dismiss

    init(user: User, validationService: ValidationServiceProtocol) {
        _viewModel = State(initialValue: UserDetailViewModel(user: user,
                                                            validation: validationService))
    }

    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Detalles del Usuario")
                    .font(.largeTitle)
                    .bold()

                VStack(alignment: .leading, spacing: 8) {
                    Text(viewModel.nameTitle)
                        .font(.headline)
                    Text(viewModel.nameText)
                        .font(.body)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text(viewModel.emailTitle)
                        .font(.headline)
                    Text(viewModel.emailText)
                        .font(.body)
                        .foregroundColor(viewModel.emailColor)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text(viewModel.phoneTitle)
                        .font(.headline)
                    Text(viewModel.phoneText)
                        .font(.body)
                }

                Spacer()
            }
            .padding()
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cerrar") {
                        dismiss()
                    }
                }
            }
        }
    }
}

