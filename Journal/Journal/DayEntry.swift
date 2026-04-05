import Foundation

struct DayEntry: Codable, Identifiable, Equatable {
    /// Stable local-calendar day key `yyyy-MM-dd` (not shown in UI).
    var id: String
    var body: String
}
