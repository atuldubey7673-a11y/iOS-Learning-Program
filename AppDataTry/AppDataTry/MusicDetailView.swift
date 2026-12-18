//
//  MusicDetailView.swift
//  AppDataTry
//
//


import SwiftUI

struct MusicDetailView: View {

    @EnvironmentObject var viewModel: ViewModel
    let music: Music

    var body: some View {
        VStack {
            Image(systemName: "music.note")
                .font(.system(size: 100))

            Text(music.title)
                .font(.largeTitle)

            Text(music.artist)

            Button {
                viewModel.selectedMusic = music
                viewModel.isPlaying = true
            } label: {
                Label("Play", systemImage: "play.fill")
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    MusicDetailView(music: Music.sampleMusic)
        .environmentObject(ViewModel())
}
