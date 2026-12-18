//
//  Model.swift
//  MyApp
//
//

import Foundation
struct Music: Identifiable{
    var id : UUID
    var title : String
    var album : String
    var artist : String
    var lyrics : String
    var duration : Int
    static let sampleMusic = Music(id: UUID(), title: "Sample Music", album: "Sample Album", artist: "Sample Artist", lyrics: "Sample Lyrics", duration: 200)
}
struct Student: Identifiable{
    var id : UUID
    var name : String
    var courseIDs : [UUID]
}
struct Course: Identifiable{
    var id : UUID
    var name : String
    var studentIDs : [UUID]
}
