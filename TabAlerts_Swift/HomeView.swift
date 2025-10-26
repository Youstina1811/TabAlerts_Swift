import SwiftUI

// Simple model for list items
struct TodoItem: Identifiable, Equatable {
    let id = UUID()
    var title: String
}

struct HomeView: View {
    @State private var items: [TodoItem] = [
        .init(title: "Review slides"),
        .init(title: "Write sample code"),
        .init(title: "Test in simulator")
    ]

    @State private var newTitle = ""
    @State private var showAlert = false
    @State private var alertMessage = "This is an alert."
    @State private var showConfirm = false
    @State private var selected: TodoItem?

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                // TextField with .onSubmit
                HStack {
                    TextField("New item…", text: $newTitle)
                        .textFieldStyle(.roundedBorder)
                        .onSubmit(addItem)

                    Button("Add", action: addItem)
                        .buttonStyle(.borderedProminent)
                }
                .padding(.horizontal)

                // List with swipe-to-delete, tap & long-press
                List {
                    ForEach(items) { item in
                        HStack {
                            Text(item.title)
                                .padding(.vertical, 6)
                                // tap -> show alert
                                .onTapGesture {
                                    alertMessage = "Tapped: \(item.title)"
                                    showAlert = true
                                }
                                // long press -> confirmation dialog
                                .onLongPressGesture(minimumDuration: 0.5) {
                                    selected = item
                                    showConfirm = true
                                }

                            Spacer(minLength: 8)
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.secondary)
                        }
                    }
                    .onDelete(perform: delete)
                }
            }
            .navigationTitle("Home")
        }
        // Attach toolbar to the NavigationStack (avoids ambiguity)
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                SwiftUI.EditButton()
            }
        }
        // Standard alert
        .alert("Notice", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
        // Confirmation dialog for long-press actions
        .confirmationDialog("Item actions",
                            isPresented: $showConfirm,
                            titleVisibility: .visible) {
            if let selected {
                Button("Duplicate “\(selected.title)”") { duplicate(selected) }
                Button("Delete", role: .destructive) {
                    if let idx = index(of: selected) {
                        delete(IndexSet(integer: idx))
                    }
                }
            }
            Button("Cancel", role: .cancel) { }
        }
    }

    // MARK: - Actions

    private func addItem() {
        let trimmed = newTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            alertMessage = "Please type something first."
            showAlert = true
            return
        }
        items.insert(.init(title: trimmed), at: 0)
        newTitle = ""
    }

    private func delete(_ offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }

    private func duplicate(_ item: TodoItem) {
        if let idx = index(of: item) {
            items.insert(.init(title: "\(item.title) (copy)"), at: idx + 1)
        }
    }

    private func index(of item: TodoItem) -> Int? {
        items.firstIndex(of: item)
    }
}
