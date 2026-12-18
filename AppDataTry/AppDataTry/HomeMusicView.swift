//
//  HomeMusicView.swift
//  MyApp
//


import SwiftUI

struct HomeMusicView: View {

    @EnvironmentObject var viewModel: ViewModel
    @State private var showingAddMusic = false

    var body: some View {

        NavigationStack {
            VStack {
                StatsView()
                SongListView()
                Divider()
                NowPlayingView()
            }
            .navigationTitle("Home Music View")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddMusic = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddMusic) {
                NavigationStack {
                    AddNewView()
                }
                .environmentObject(viewModel)
            }
        }
    }
}

#Preview {
    HomeMusicView()
        .environmentObject(ViewModel())
}
