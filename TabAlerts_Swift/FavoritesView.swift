import SwiftUI

struct FavoritesView: View {
    @State private var tips = [
        "Use .tabItem with Label and SF Symbols",
        "Try .tabViewStyle(.page) for swipeable pages",
        "Use .alert and .confirmationDialog for UX"
    ]

    var body: some View {
        VStack(spacing: 12) {
            Text("Your Favorites")
                .font(.largeTitle)
                .padding(.top, 8)

            List(tips, id: \.self) { tip in
                Label(tip, systemImage: "star.fill")
            }
        }
    }
}

