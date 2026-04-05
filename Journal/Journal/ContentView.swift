import SwiftUI

struct ContentView: View {
    @ObservedObject var store: JournalStore
    @Environment(\.scenePhase) private var scenePhase
    @State private var didScrollToToday = false

    private var todayId: String {
        JournalStore.dayId(for: Date())
    }

    var body: some View {
        NavigationStack {
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 24) {
                        ForEach(store.days) { day in
                            DaySectionView(
                                store: store,
                                dayId: day.id,
                                displayDate: JournalStore.displayDate(dayId: day.id),
                                isToday: day.id == todayId
                            )
                            .id(day.id)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                }
                .onAppear {
                    guard !didScrollToToday else { return }
                    didScrollToToday = true
                    DispatchQueue.main.async {
                        proxy.scrollTo(todayId, anchor: .top)
                    }
                }
                .onChange(of: scenePhase) { phase in
                    switch phase {
                    case .active:
                        store.ensureToday()
                    case .inactive, .background:
                        store.saveImmediate()
                    @unknown default:
                        break
                    }
                }
            }
            .navigationTitle("Journal")
            .navigationBarTitleDisplayMode(.inline)
            .background(Color(.systemGroupedBackground))
        }
    }
}

private struct DaySectionView: View {
    @ObservedObject var store: JournalStore
    let dayId: String
    let displayDate: String
    let isToday: Bool

    private var bodyText: Binding<String> {
        Binding(
            get: { store.days.first(where: { $0.id == dayId })?.body ?? "" },
            set: { store.updateBody(dayId: dayId, body: $0) }
        )
    }

    private var estimatedMinHeight: CGFloat {
        let text = store.days.first(where: { $0.id == dayId })?.body ?? ""
        let lines = max(1, text.components(separatedBy: "\n").count)
        let wrapped = max(lines, text.count / 42 + 1)
        return min(360, max(120, CGFloat(wrapped) * 22 + 32))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(displayDate)
                .font(.title2.weight(.semibold))
                .accessibilityAddTraits(.isHeader)

            EndCaretTextEditor(
                text: bodyText,
                moveCaretToEndOnAppear: isToday
            )
            .frame(minHeight: estimatedMinHeight)
            .padding(10)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
    }
}

#Preview {
    ContentView(store: JournalStore())
}
