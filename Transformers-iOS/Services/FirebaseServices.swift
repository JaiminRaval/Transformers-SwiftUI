//
//  FirebaseServices.swift
//  Transformers-iOS
//
//  Created by Jaimin Raval on 12/12/26.
//

import Foundation
import FirebaseCore
import FirebaseFirestore

final class FirebaseServices {
    
}

/*
 
 i need to do CRUD for this pokemon data on firebase database.
 create both UI and View models for all 4 CRUD operations in SwiftUI, keep UI minimal.

 struct Pokemon: Codable {
     let id: UUID
     let ability: String
     let attackType: String
     let color: String
     let img: String
     let gen: Int16
     let level: Int16
     let name: String
     let nature: String
     let type: String
 }

 I already have this view for fetching images which you can use
 import SwiftUI
 // native AsyncImage, no third party lib needed
 // phase gives clean states without extra @State vars
 struct PokemonArtworkView: View {
     let urlString: String
     var body: some View {
         AsyncImage(url: URL(string: urlString)) { phase in
             switch phase {
             case .empty:
                 ProgressView()
             case .success(let image):
                 image
                     .resizable()
                     .scaledToFit()
             case .failure:
                 Image(systemName: "photo")
                     .foregroundStyle(.secondary)
             @unknown default:
                 EmptyView()
             }
         }
     }
 }

 you can do it and do it gracefully
 
 I went with Firestore (document-per-Pokemon, keyed by `id.uuidString`), since it maps cleanly onto Codable structs. Quick tour of the six files:

 - **PokemonRepository** — the only place touching Firestore. `create`, `fetchAll`, `listen` (realtime), `update`, `delete`.
 - **PokemonListViewModel** — Read + Delete. Uses a snapshot listener, so the list updates itself after any write anywhere in the app — no manual refetching.
 - **PokemonFormViewModel** — Create + Update, one shared implementation. If it's handed a `Pokemon`, it's editing; otherwise it's creating.
 - **PokemonListView** — plain `List` with your `PokemonArtworkView` as the thumbnail, swipe-to-delete, `+` to add.
 - **PokemonFormView** — one `Form` reused for both add and edit.

 Setup (two steps, not in the files since they're app-wide):
 1. Add the Firebase SDK via SPM (`https://github.com/firebase/firebase-ios-sdk`), pick the **FirebaseFirestore** and **FirebaseCore** products. You don't need `FirebaseFirestoreSwift` — its Codable support (`setData(from:)`, `data(as:)`) has lived inside `FirebaseFirestore` since SDK 10.17.
 2. Call `FirebaseApp.configure()` once, in your `App`'s `init()`.

 Then `PokemonListView()` is your entry point. One thing worth flagging: there are no Firestore security rules here — as written, anyone can read/write the `pokemons` collection, which is fine for prototyping but you'll want rules before shipping.
 */
