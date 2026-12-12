//
//  Transformer.swift
//  Transformers-iOS
//
//  Created by Jaimin Raval on 12/12/26.
//


import Foundation
import FirebaseFirestore



struct Transformer: Identifiable, Codable, Hashable {
    @DocumentID var id: String?
    var name: String
    var faction: Faction
    var altMode: String
    var powerLevel: Int          // 1...10 (great for a Slider or Stepper)
    var weapons: [String]        // Teaches Firestore Arrays
    var isActive: Bool           // Teaches SwiftUI Toggles
    @ServerTimestamp var createdAt: Date?
}



enum Faction: String, Codable, CaseIterable, Identifiable {
    case autobot = "Autobot"
    case decepticon = "Decepticon"
    case neutral = "Neutral"
    
    var id: String { rawValue }
}



// MARK: - Sample Data for SwiftUI Previews & Testing
extension Transformer {
    static let sample = Transformer(
        id: "preview-1",
        name: "Optimus Prime",
        faction: .autobot,
        altMode: "Semi-Truck",
        powerLevel: 10,
        weapons: ["Ion Blaster", "Energon Axe"],
        isActive: true
    )
    
    static let samples: [Transformer] = [
        sample,
        Transformer(
            id: "preview-2",
            name: "Megatron",
            faction: .decepticon,
            altMode: "Cybertronian Jet",
            powerLevel: 10,
            weapons: ["Fusion Cannon"],
            isActive: true
        ),
        Transformer(
            id: "preview-3",
            name: "Bumblebee",
            faction: .autobot,
            altMode: "Chevrolet Camaro",
            powerLevel: 7,
            weapons: ["Stinger Blaster"],
            isActive: true
        )
    ]
}
