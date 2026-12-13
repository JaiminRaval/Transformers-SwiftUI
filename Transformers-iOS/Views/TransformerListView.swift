//
//  TransformerListView.swift
//  Transformers-iOS
//
//  Created by Jaimin Raval on 13/12/26.
//


import SwiftUI

struct TransformerListView: View {
    @State private var viewModel = TransformerViewModel()
    @State private var showingAddForm = false

    var body: some View {
        NavigationStack {
            List {
                if let error = viewModel.errorMessage {
                    Text(error).foregroundStyle(.red)
                }

                ForEach(viewModel.transformers) { transformer in
                    NavigationLink {
                        TransformerDetailView(viewModel: viewModel, id: transformer.id)
                    } label: {
                        VStack(alignment: .leading) {
                            Text(transformer.name).font(.headline)
                            Text("\(transformer.faction.rawValue) • \(transformer.altMode)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete { offsets in
                    let selected = offsets.map { viewModel.transformers[$0] }
                    Task {
                        for transformer in selected {
                            await viewModel.delete(transformer)
                        }
                    }
                }
            }
            .navigationTitle("Transformers")
            .toolbar {
                Button("Add", systemImage: "plus") { showingAddForm = true }
            }
            .sheet(isPresented: $showingAddForm) {
                TransformerFormView(
                    viewModel: viewModel,
                    transformer: Transformer(name: "", faction: .autobot, altMode: "")
                )
            }
            .task { await viewModel.load() }
            .refreshable { await viewModel.load() }
        }
    }
}

#Preview {
    TransformerListView()
}
