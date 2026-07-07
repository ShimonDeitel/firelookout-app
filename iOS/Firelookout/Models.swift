import Foundation

struct BurnEntry: Identifiable, Codable, Equatable {
    let id: UUID
    var createdAt: Date
    var region: String
    var status: String
    var notes: String

    init(id: UUID = UUID(), createdAt: Date = Date(), region: String = "", status: String = "", notes: String = "") {
        self.id = id
        self.createdAt = createdAt
        self.region = region
        self.status = status
        self.notes = notes
    }
}
