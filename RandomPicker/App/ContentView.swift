import SwiftUI

struct ContentView: View {
    @EnvironmentObject var settingsVM: SettingsViewModel

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Pick", systemImage: "hand.point.right.fill")
                }
                .tag(0)

            HistoryView()
                .tabItem {
                    Label("History", systemImage: "clock.fill")
                }
                .tag(1)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(2)
        }
        .tint(ThemeManager.Colors.primary)
    }
}

#Preview {
    ContentView()
        .environmentObject(SettingsViewModel())
}