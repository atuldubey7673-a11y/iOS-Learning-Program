//
//  AddNewView.swift
//  MyApp
//
//


import SwiftUI
struct AddNewView: View {
    @State private var newTitle: String = ""
    @EnvironmentObject var viewModel: ViewModel
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    TextField("Enter New Title", text: $newTitle)

                    Button("Add") {
                        viewModel.addMusic(title: newTitle)
                        dismiss()
                    }
                    .disabled(newTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                .padding()

                Spacer()
            }
            .navigationTitle("Add New Music")
        }
    }
}

#Preview {
    AddNewView()
        .environmentObject(ViewModel())
}
