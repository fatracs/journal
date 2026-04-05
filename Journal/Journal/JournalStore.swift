import Foundation
import SwiftUI

@MainActor
final class JournalStore: ObservableObject {
    @Published private(set) var days: [DayEntry] = []

    private let fileURL: URL
    private var saveTask: Task<Void, Never>?

    init() {
        let dir = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first!
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        fileURL = dir.appendingPathComponent("journal.json", isDirectory: false)
        load()
        ensureToday()
    }

    /// Calendar day id in the device’s current timezone (`Calendar.current`).
    static func dayId(for date: Date) -> String {
        let cal = Calendar.current
        let c = cal.dateComponents([.year, .month, .day], from: cal.startOfDay(for: date))
        guard let y = c.year, let m = c.month, let d = c.day else { return "" }
        return String(format: "%04d-%02d-%02d", y, m, d)
    }

    /// PRD: `M/D/YYYY` (e.g. `4/2/2026`), no leading-zero padding on month/day.
    static func displayDate(dayId: String) -> String {
        let parts = dayId.split(separator: "-").compactMap { Int($0) }
        guard parts.count == 3 else { return dayId }
        let month = parts[1]
        let day = parts[2]
        let year = parts[0]
        return "\(month)/\(day)/\(year)"
    }

    func load() {
        guard let data = try? Data(contentsOf: fileURL),
              let decoded = try? JSONDecoder().decode([DayEntry].self, from: data)
        else { return }
        days = decoded.sorted { $0.id > $1.id }
    }

    /// Inserts **today** at the top when the calendar date is new (PRD §6 / F-5).
    func ensureToday() {
        let today = Self.dayId(for: Date())
        guard days.first?.id != today else { return }
        days.insert(DayEntry(id: today, body: ""), at: 0)
        saveDebounced()
    }

    func updateBody(dayId: String, body: String) {
        guard let i = days.firstIndex(where: { $0.id == dayId }) else { return }
        days[i].body = body
        saveDebounced()
    }

    func saveDebounced() {
        saveTask?.cancel()
        saveTask = Task {
            try? await Task.sleep(nanoseconds: 400_000_000)
            guard !Task.isCancelled else { return }
            saveImmediate()
        }
    }

    func saveImmediate() {
        saveTask?.cancel()
        saveTask = nil
        guard let data = try? JSONEncoder().encode(days) else { return }
        try? data.write(to: fileURL, options: [.atomic])
    }
}
