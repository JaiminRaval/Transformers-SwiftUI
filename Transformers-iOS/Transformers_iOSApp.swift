//
//  Transformers_iOSApp.swift
//  Transformers-iOS
//
//  Created by Jaimin Raval on 12/12/26.
//

import SwiftUI
import FirebaseCore


class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
    return true
  }
}


@main
struct Transformers_iOSApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    var body: some Scene {
        WindowGroup {
            TransformerListView()
        }
    }
}


//      Transformers/
//      ├── TransformersApp.swift
//      ├── GoogleService-Info.plist        (downloaded from Firebase)
//      ├── Models/
//      │   └── Transformer.swift
//      ├── Services/
//      │   └── TransformerService.swift
//      ├── ViewModels/
//      │   └── TransformerViewModel.swift
//      └── Views/
//          ├── TransformerListView.swift
//          ├── TransformerDetailView.swift
//          └── TransformerFormView.swift
