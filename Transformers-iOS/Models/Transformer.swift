//
//  Transformer.swift
//  Transformers-iOS
//
//  Created by Jaimin Raval on 12/12/26.
//

import Foundation
import FirebaseFirestore

enum Faction: String, Codable, CaseIterable, Identifiable {
    case autobot = "Autobot"
    case decepticon = "Decepticon"

    var id: Self { self }
}

struct Transformer: Identifiable, Codable, Hashable {
    @DocumentID var id: String? = nil   // Filled in by Firestore
    var name: String
    var faction: Faction
    var altMode: String                 // e.g. "Semi-truck", "Jet"
    var powerLevel: Int = 5             // 1 to 10
    var abilities: [String] = []
    var isActive: Bool = true
    var createdAt: Date = Date()
}

extension Transformer {
    static let sample = Transformer(
        name: "Optimus Prime",
        faction: .autobot,
        altMode: "Semi-truck",
        powerLevel: 10,
        abilities: ["Leadership", "Energon Axe"]
    )
}
