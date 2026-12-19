import SwiftUI

struct LabTabView: View {
    @EnvironmentObject var store: AppStore
    @State private var selectedLab: VirtualLabKind = .circuit

    var body: some View {
        NavigationStack {
            ZStack {
                LabBackgroundView(accentHex: selectedLab.accentHex)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        headerRow
                        labPickerStrip

                        activeSimulatorView
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 28)
                }
            }
            .navigationBarHidden(true)
        }
    }

    private var headerRow: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text(store.t("Virtual Science Labs", "互动虚拟实验室"))
                    .font(.system(size: 22, weight: .heavy, design: .rounded))
                    .foregroundColor(SciTheme.inkPrimary)
                Text(store.t("Touch, test & discover real physics, chemistry & space", "动手拖拽、切换材料，实时观察真实物理化学现象"))
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundColor(SciTheme.inkSecondary)
            }
            Spacer()
            LabTagView(
                text: "\(store.progress.completedLabs.count)/\(VirtualLabKind.allCases.count)",
                color: SciTheme.teal
            )
        }
    }

    private var labPickerStrip: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(VirtualLabKind.allCases) { lab in
                    let isSelected = selectedLab == lab
                    let isDone = store.progress.completedLabs.contains(lab.rawValue)
                    Button(action: {
                        selectedLab = lab
                        SoundManager.shared.playTap()
                        HapticsManager.shared.tap()
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: lab.icon)
                                .font(.system(size: 13, weight: .bold))
                            Text(store.t(lab.title))
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                            if isDone {
                                Image(systemName: "checkmark.circle.fill")
                                    .font(.system(size: 12))
                                    .foregroundColor(isSelected ? .white : SciTheme.emerald)
                            }
                        }
                        .foregroundColor(isSelected ? .white : SciTheme.inkPrimary)
                        .padding(.horizontal, 13)
                        .padding(.vertical, 9)
                        .background(
                            Capsule()
                                .fill(isSelected ? Color(hex: lab.accentHex) : Color.white)
                                .overlay(Capsule().stroke(isSelected ? Color.clear : SciTheme.border, lineWidth: 1.2))
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.vertical, 2)
        }
    }

    @ViewBuilder
    private var activeSimulatorView: some View {
        switch selectedLab {
        case .circuit:
            CircuitSandboxView()
        case .matterPh:
            MatterPhLabView()
        case .lever:
            LeverBalanceLabView()
        case .cosmos:
            CosmosMoonLabView()
        case .optics:
            PrismOpticsLabView()
        }
    }
}
