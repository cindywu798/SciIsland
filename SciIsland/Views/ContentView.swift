import SwiftUI

enum MainTab: Int, CaseIterable {
    case map
    case labs
    case arena
    case buddy
    case profile
}

struct ContentView: View {
    @EnvironmentObject var store: AppStore
    @State private var selectedTab: MainTab = .map

    var body: some View {
        ZStack(alignment: .top) {
            TabView(selection: $selectedTab) {
                MapTabView()
                    .tabItem {
                        Label(store.t("Island", "科学岛"), systemImage: "map.fill")
                    }
                    .tag(MainTab.map)

                LabTabView()
                    .tabItem {
                        Label(store.t("Labs", "实验室"), systemImage: "flask.fill")
                    }
                    .tag(MainTab.labs)

                ChallengeTabView()
                    .tabItem {
                        Label(store.t("Arena", "擂台"), systemImage: "bolt.circle.fill")
                    }
                    .tag(MainTab.arena)

                BuddyTabView()
                    .tabItem {
                        Label(store.t("Nova", "奇奇"), systemImage: "bird.fill")
                    }
                    .tag(MainTab.buddy)

                ProfileTabView()
                    .tabItem {
                        Label(store.t("Profile", "档案"), systemImage: "chart.bar.fill")
                    }
                    .tag(MainTab.profile)
            }
            .tint(SciTheme.teal)

            if let message = store.toastMessage {
                Text(message)
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(SciTheme.inkPrimary.opacity(0.94))
                            .shadow(color: Color.black.opacity(0.18), radius: 8, y: 4)
                    )
                    .padding(.top, 10)
                    .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
        .animation(.spring(response: 0.35, dampingFraction: 0.8), value: store.toastMessage)
    }
}
