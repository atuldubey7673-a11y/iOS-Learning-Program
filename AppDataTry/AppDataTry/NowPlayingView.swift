//
//  NowPlayingView.swift
//  AppDataTry
//
//

import SwiftUI

struct NowPlayingView: View {

    @EnvironmentObject var viewModel: ViewModel

    var body: some View {
        VStack {
            if let song = viewModel.selectedMusic {
                HStack {
                    VStack {
                        Text(song.title)
                            .font(.headline)

                        Text(song.artist)
                            .foregroundStyle(.secondary)
                    }

                    Button {
                        viewModel.isPlaying.toggle()
                    } label: {
                        Image(systemName: viewModel.isPlaying
                              ? "pause.circle.fill"
                              : "play.circle.fill")
                    }
                }
            } else {
                Text("Nothing Playing")
            }
        }
    }
}

#Preview {
    NowPlayingView()
        .environmentObject(ViewModel())
}
