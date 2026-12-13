//
//  TransformerFormView.swift
//  Transformers-iOS
//
//  Created by Jaimin Raval on 13/12/26.
//


import SwiftUI

struct TransformerFormView: View {
    let viewModel: TransformerViewModel
    @State var transformer: Transformer   // A draft copy
    @State private var abilitiesText = ""
    @State private var isSaving = false
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $transformer.name)
                TextField("Alt Mode", text: $transformer.altMode)

                Picker("Faction", selection: $transformer.faction) {
                    ForEach(Faction.allCases) { faction in
                        Text(faction.rawValue).tag(faction)
                    }
                }

                Stepper("Power Level: \(transformer.powerLevel)",
                        value: $transformer.powerLevel, in: 1...10)
                Toggle("Active", isOn: $transformer.isActive)
                TextField("Abilities (comma separated)", text: $abilitiesText)

                if let error = viewModel.errorMessage {
                    Text(error).foregroundStyle(.red)
                }
            }
            .navigationTitle(transformer.id == nil ? "New Transformer" : "Edit Transformer")
            .onAppear {
                abilitiesText = transformer.abilities.joined(separator: ", ")
                viewModel.errorMessage = nil
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .disabled(transformer.name.isEmpty || isSaving)
                }
            }
        }
    }

    private func save() {
        transformer.abilities = abilitiesText
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
        isSaving = true
        Task {
            if await viewModel.save(transformer) { dismiss() }
            isSaving = false
        }
    }
}

#Preview("New") {
    TransformerFormView(viewModel: TransformerViewModel(), transformer:Transformer.sample)
}
