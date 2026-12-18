//
//  EditMusicView.swift
//  MyApp
//
//

import SwiftUI

struct EditMusicView: View {
    @Binding var  music : Music
    var body: some View {
        Form{
            Section("Music Detail"){
                TextField("Title", text: $music.title)
                TextField("Album", text: $music.album)
                TextField("Artist", text: $music.artist)
                TextField("Lyrics", text: $music.lyrics)
            }}
    }
}

#Preview {
    EditMusicView(music: .constant(Music(id: UUID(), title: "", album: "", artist: "", lyrics: "", duration: 100)))
}
