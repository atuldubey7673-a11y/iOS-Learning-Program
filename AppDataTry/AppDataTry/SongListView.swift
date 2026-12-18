//
//  SongListView.swift
//  AppDataTry
//
//


import SwiftUI

struct SongListView: View {

    @EnvironmentObject var viewModel: ViewModel

    var body: some View {
        List {
            ForEach(viewModel.musicLists) { music in

                NavigationLink {
                    MusicDetailView(music: music)
                } label: {
                    Text(music.title)
                }
                .swipeActions {
                    Button(role: .destructive) {
                        viewModel.deleteMusic(id: music.id)
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }
            }
        }
    }
}

#Preview {
    SongListView()
        .environmentObject(ViewModel())
}
