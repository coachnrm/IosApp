import Foundation

struct QueueItem: Codable, Identifiable {
    let qid: Int
    
    var id: Int { qid }
}
