//
//  TransformerDetailView.swift
//  Transformers-iOS
//
//  Created by Jaimin Raval on 13/12/26.
//


import SwiftUI

struct TransformerDetailView: View {
    let viewModel: TransformerViewModel
    let id: String?
    @State private var showingEditForm = false

    // Looked up each time, so edits show immediately
    private var transformer: Transformer? {
        viewModel.transformers.first { $0.id == id }
    }

    var body: some View {
        if let transformer {
            List {
                LabeledContent("Faction", value: transformer.faction.rawValue)
                LabeledContent("Alt Mode", value: transformer.altMode)
                LabeledContent("Power Level", value: "\(transformer.powerLevel)")
                LabeledContent("Active", value: transformer.isActive ? "Yes" : "No")

                Section("Abilities") {
                    ForEach(transformer.abilities, id: \.self) { Text($0) }
                }
            }
            .navigationTitle(transformer.name)
            .toolbar {
                Button("Edit") { showingEditForm = true }
            }
            .sheet(isPresented: $showingEditForm) {
                TransformerFormView(viewModel: viewModel, transformer: transformer)
            }
        }
    }
}

#Preview {
    TransformerDetailView(viewModel: TransformerViewModel(), id: Transformer.sample.id)
}
