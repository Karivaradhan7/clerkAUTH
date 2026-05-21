//
//  clerkAuthApp.swift
//  clerkAuth
//
//  Created by KARIVARADHAN on 19/05/26.
//

import SwiftUI

@main
struct clerkAuthApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
