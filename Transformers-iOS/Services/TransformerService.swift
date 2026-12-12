//
//  FirebaseServices.swift
//  Transformers-iOS
//
//  Created by Jaimin Raval on 12/12/26.
//

import Foundation
import FirebaseCore
import FirebaseFirestore


@MainActor
struct TransformerService {
    private var collection: CollectionReference {
        Firestore.firestore().collection("transformers")
    }

    func create(_ transformer: Transformer) async throws {
        let data = try Firestore.Encoder().encode(transformer)
        try await collection.document().setData(data)
    }

    func fetchAll() async throws -> [Transformer] {
        let snapshot = try await collection.order(by: "name").getDocuments()
        return try snapshot.documents.map { try $0.data(as: Transformer.self) }
    }

    func update(_ transformer: Transformer) async throws {
        guard let id = transformer.id else { return }
        let data = try Firestore.Encoder().encode(transformer)
        try await collection.document(id).setData(data)
    }

    func delete(_ transformer: Transformer) async throws {
        guard let id = transformer.id else { return }
        try await collection.document(id).delete()
    }
}
