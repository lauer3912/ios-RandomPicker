import SwiftUI

struct HomeView: View {
    @EnvironmentObject var settingsVM: SettingsViewModel
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                AdaptiveColors().background
                    .ignoresSafeArea()

                VStack(spacing: 24) {
                    Spacer()

                    // Title
                    Text("What should I pick?")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundColor(AdaptiveColors().text)

                    // Options input
                    OptionInputView(
                        inputText: $viewModel.inputText,
                        onAdd: viewModel.addOption
                    )
                    .padding(.horizontal)

                    // Options list
                    if !viewModel.options.isEmpty {
                        OptionsListView(
                            options: $viewModel.options,
                            onDelete: viewModel.removeOption
                        )
                        .frame(maxHeight: 200)
                        .padding(.horizontal)
                    }

                    // Hint text
                    Text(viewModel.hintText)
                        .font(.caption)
                        .foregroundColor(AdaptiveColors().textSecondary)

                    Spacer()

                    // Animation Preview or Pick Button
                    if viewModel.isAnimating {
                        if settingsVM.settings.animationType == .slotMachine {
                            SlotMachineView(options: viewModel.options.map { $0.text })
                        } else {
                            SpinnerView(options: viewModel.options.map { $0.text })
                        }
                    }

                    Spacer()

                    // Pick Button
                    PickButton(
                        canPick: viewModel.canPick,
                        isAnimating: viewModel.isAnimating,
                        animationType: settingsVM.settings.animationType
                    ) {
                        viewModel.pick(settings: settingsVM.settings)
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 40)
                }
            }
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .alert("Maximum Options", isPresented: $viewModel.showMaxAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("You can add up to 20 options.")
            }
            .sheet(isPresented: $viewModel.showResult) {
                ResultModalView(result: viewModel.selectedResult) {
                    viewModel.dismissResult()
                }
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(SettingsViewModel())
}