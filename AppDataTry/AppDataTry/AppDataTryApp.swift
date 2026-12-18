//
//  AppDataTryApp.swift
//  AppDataTry
//
//


import SwiftUI

@main
struct AppDataTryAppApp: App {

    @StateObject private var viewModel = ViewModel()

    var body: some Scene {
        WindowGroup {
            HomeMusicView()
                .environmentObject(viewModel)
        }
    }
}
