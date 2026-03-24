//
//  MVVMSwiftDataApp.swift
//  MVVMSwiftData
//
//  Created by G Yacobu on 23/03/26.
//

import SwiftUI

@main
struct MVVMSwiftDataApp: App {
    
    private let container = AppContainer()
    var body: some Scene {
        WindowGroup {
            ProductView(container: container)
        }
    }
}
