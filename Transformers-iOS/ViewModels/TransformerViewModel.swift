//
//  TransformerViewModel.swift
//  Transformers-iOS
//
//  Created by Jaimin Raval on 13/12/26.
//
import Foundation
import Observation

@MainActor
@Observable
final class TransformerViewModel {
    private(set) var transformers: [Transformer] = []
    var errorMessage: String?

    private let service = TransformerService()

    func load() async {
        do {
            errorMessage = nil
            transformers = try await service.fetchAll()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // Creates or updates, depending on whether there's an ID
    func save(_ transformer: Transformer) async -> Bool {
        do {
            errorMessage = nil
            if transformer.id == nil {
                try await service.create(transformer)
            } else {
                try await service.update(transformer)
            }
            await load()
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }

    func delete(_ transformer: Transformer) async {
        do {
            errorMessage = nil
            try await service.delete(transformer)
            await load()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
