
import Foundation
import SwiftUI
import Combine

class ViewModel: ObservableObject {

    @Published var musicLists: [Music] = [
        Music(
            id: UUID(),
            title: "Title 1",
            album: "Album 1",
            artist: "Artist 1",
            lyrics: "Lyrics 1",
            duration: 100
        ),
        Music(
            id: UUID(),
            title: "Title 2",
            album: "Album 2",
            artist: "Artist 2",
            lyrics: "Lyrics 2",
            duration: 200
        )
    ]

    var totalSongs: Int {
        musicLists.count
    }

    @Published var lastAddedTitle: String = ""
    @Published var selectedMusic: Music? = nil
    @Published var isPlaying: Bool = false

    func addMusic(title: String) {
        let newMusic = Music(
            id: UUID(),
            title: title,
            album: "",
            artist: "",
            lyrics: "",
            duration: 0
        )

        musicLists.append(newMusic)
        lastAddedTitle = title
    }

    func deleteMusic(id: UUID) {
        musicLists.removeAll { $0.id == id }
    }
}

