import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var settingsVM: SettingsViewModel

    var body: some View {
        NavigationStack {
            ZStack {
                AdaptiveColors().background
                    .ignoresSafeArea()

                List {
                    // Animation Type
                    Section {
                        ForEach(AppSettings.AnimationType.allCases, id: \.self) { type in
                            Button(action: {
                                settingsVM.setAnimationType(type)
                            }) {
                                HStack {
                                    Image(systemName: type.icon)
                                        .foregroundColor(ThemeManager.Colors.primary)
                                        .frame(width: 30)

                                    Text(type.displayName)
                                        .foregroundColor(AdaptiveColors().text)

                                    Spacer()

                                    if settingsVM.settings.animationType == type {
                                        Image(systemName: "checkmark")
                                            .foregroundColor(ThemeManager.Colors.primary)
                                    }
                                }
                            }
                        }
                    } header: {
                        Text("Animation Style")
                    }
                    .listRowBackground(AdaptiveColors().card)

                    // Sound & Haptic
                    Section {
                        Toggle(isOn: Binding(
                            get: { settingsVM.settings.soundEnabled },
                            set: { _ in settingsVM.toggleSound() }
                        )) {
                            HStack {
                                Image(systemName: settingsVM.settings.soundEnabled ? "speaker.wave.2.fill" : "speaker.slash.fill")
                                    .foregroundColor(ThemeManager.Colors.primary)
                                    .frame(width: 30)
                                Text("Sound Effects")
                            }
                        }
                        .tint(ThemeManager.Colors.primary)

                        Toggle(isOn: Binding(
                            get: { settingsVM.settings.hapticEnabled },
                            set: { _ in settingsVM.toggleHaptic() }
                        )) {
                            HStack {
                                Image(systemName: "hand.tap.fill")
                                    .foregroundColor(ThemeManager.Colors.primary)
                                    .frame(width: 30)
                                Text("Haptic Feedback")
                            }
                        }
                        .tint(ThemeManager.Colors.primary)
                    } header: {
                        Text("Feedback")
                    }
                    .listRowBackground(AdaptiveColors().card)

                    // Theme
                    Section {
                        ForEach(AppSettings.ThemeMode.allCases, id: \.self) { mode in
                            Button(action: {
                                settingsVM.setThemeMode(mode)
                            }) {
                                HStack {
                                    Image(systemName: mode.icon)
                                        .foregroundColor(ThemeManager.Colors.primary)
                                        .frame(width: 30)

                                    Text(mode.displayName)
                                        .foregroundColor(AdaptiveColors().text)

                                    Spacer()

                                    if settingsVM.settings.themeMode == mode {
                                        Image(systemName: "checkmark")
                                            .foregroundColor(ThemeManager.Colors.primary)
                                    }
                                }
                            }
                        }
                    } header: {
                        Text("Appearance")
                    }
                    .listRowBackground(AdaptiveColors().card)

                    // About
                    Section {
                        HStack {
                            Text("Version")
                            Spacer()
                            Text("1.0.0")
                                .foregroundColor(AdaptiveColors().textSecondary)
                        }

                        Link(destination: URL(string: "https://github.com/lauer3912/ios-RandomPicker")!) {
                            HStack {
                                Text("Source Code")
                                    .foregroundColor(AdaptiveColors().text)
                                Spacer()
                                Image(systemName: "arrow.up.right.square")
                                    .foregroundColor(ThemeManager.Colors.primary)
                            }
                        }
                    } header: {
                        Text("About")
                    }
                    .listRowBackground(AdaptiveColors().card)
                }
                .listStyle(.insetGrouped)
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(SettingsViewModel())
}