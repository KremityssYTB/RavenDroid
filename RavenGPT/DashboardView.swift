import SwiftUI
import UIKit

struct DashboardView: View {
    @State private var selectedTab = 0
    @State private var aimAssistReminder = true
    @State private var graphicsPreset = "Ultra Realistic"
    private let tabs = ["Overview", "Aim", "Graphics", "Device"]

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.035, blue: 0.04).ignoresSafeArea()
            VStack(spacing: 0) {
                header
                HStack(spacing: 8) {
                    ForEach(Array(tabs.enumerated()), id: \.offset) { index, title in
                        Button { selectedTab = index } label: {
                            Text(title.uppercased()).font(.system(size: 10, weight: .bold, design: .monospaced))
                                .foregroundStyle(selectedTab == index ? .black : .white.opacity(0.65))
                                .padding(.vertical, 11).frame(maxWidth: .infinity)
                                .background(selectedTab == index ? Color.white : Color.white.opacity(0.07))
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                }.padding(.horizontal, 18).padding(.top, 18)
                ScrollView { tabContent.padding(18) }
                footer
            }
        }.preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12).fill(Color.white)
                Image(systemName: "bird.fill").font(.system(size: 25, weight: .bold)).foregroundStyle(.black)
            }.frame(width: 48, height: 48)
            VStack(alignment: .leading, spacing: 3) {
                Text("RAVEN GPT").font(.system(size: 21, weight: .black, design: .rounded)).tracking(2)
                Text("TACTICAL SETTINGS COMPANION").font(.system(size: 9, weight: .semibold, design: .monospaced)).tracking(1.3).foregroundStyle(.white.opacity(0.45))
            }
            Spacer()
            Circle().fill(Color.white).frame(width: 7, height: 7)
            Text("READY").font(.system(size: 9, weight: .bold, design: .monospaced))
        }.padding(.horizontal, 20).padding(.top, 18).padding(.bottom, 14)
    }

    @ViewBuilder private var tabContent: some View {
        switch selectedTab {
        case 0:
            VStack(alignment: .leading, spacing: 14) {
                heroCard
                sectionTitle("QUICK MODULES")
                moduleCard("AIM PRACTICE", "Built-in aim assist reminder and sensitivity notes", "scope")
                moduleCard("VISUAL PROFILE", "Ultra-realistic settings checklist", "viewfinder")
                moduleCard("DEVICE STATUS", "Local iPhone and iOS compatibility info", "iphone")
            }
        case 1:
            VStack(alignment: .leading, spacing: 14) {
                sectionTitle("AIM PRACTICE")
                settingRow("Built-in Aim Assist", detail: "Use CODM's own supported setting") {
                    Toggle("", isOn: $aimAssistReminder).labelsHidden().tint(.white)
                }
                moduleCard("TRACKING DRILL", "Practice following moving targets without firing.", "target")
                moduleCard("SENSITIVITY NOTES", "Record and compare camera / firing sensitivity.", "slider.horizontal.3")
                note("This app does not add aim magnetism, automate aiming, or change hit registration.")
            }
        case 2:
            VStack(alignment: .leading, spacing: 14) {
                sectionTitle("GRAPHICS PROFILE")
                Text("SELECT PRESET").font(.system(size: 10, weight: .bold, design: .monospaced)).foregroundStyle(.white.opacity(0.5))
                Picker("Graphics preset", selection: $graphicsPreset) {
                    Text("Ultra Realistic").tag("Ultra Realistic")
                    Text("Balanced").tag("Balanced")
                    Text("Battery Saver").tag("Battery Saver")
                }.pickerStyle(.segmented).tint(.white)
                moduleCard("RECOMMENDED CHECKLIST", "Use the highest stable frame rate, high graphics where available, anti-aliasing if stable, and reduce depth of field for clarity.", "sparkles")
                note("These are recommendations to apply manually in CODM. The app cannot force unsupported graphics settings.")
            }.padding(.top, 4)
        default:
            VStack(alignment: .leading, spacing: 14) {
                sectionTitle("DEVICE INFORMATION")
                infoRow("Device", UIDevice.current.model)
                infoRow("System", "iOS " + UIDevice.current.systemVersion)
                infoRow("Jailbreak status", "Not determined — no system modification attempted")
                infoRow("App mode", "Standalone companion")
                note("Device information is read locally. No game files are accessed.")
            }
        }
    }

    private var heroCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("FIELD CONFIGURATION").font(.system(size: 10, weight: .bold, design: .monospaced)).foregroundStyle(.white.opacity(0.55))
            Text("CONTROL YOUR\nSETUP. NOT THE GAME.").font(.system(size: 27, weight: .black, design: .rounded)).tracking(0.5)
            Text("Practice profiles • visual settings • device status").font(.system(size: 11, design: .monospaced)).foregroundStyle(.white.opacity(0.55))
        }.frame(maxWidth: .infinity, alignment: .leading).padding(20)
            .background(LinearGradient(colors: [Color.white.opacity(0.14), Color.white.opacity(0.035)], startPoint: .topLeading, endPoint: .bottomTrailing))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.white.opacity(0.13), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var footer: some View {
        Text("RAVEN GPT  •  INDEPENDENT COMPANION  •  NOT AFFILIATED WITH ACTIVISION")
            .font(.system(size: 8, weight: .medium, design: .monospaced)).foregroundStyle(.white.opacity(0.35))
            .multilineTextAlignment(.center).padding(.vertical, 13).padding(.horizontal, 12)
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title).font(.system(size: 10, weight: .bold, design: .monospaced)).tracking(1.5).foregroundStyle(.white.opacity(0.55))
    }
    private func moduleCard(_ title: String, _ detail: String, _ symbol: String) -> some View {
        HStack(spacing: 13) {
            Image(systemName: symbol).font(.system(size: 18, weight: .semibold)).frame(width: 40, height: 40).background(Color.white.opacity(0.09)).clipShape(RoundedRectangle(cornerRadius: 10))
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.system(size: 12, weight: .bold, design: .monospaced))
                Text(detail).font(.system(size: 10)).foregroundStyle(.white.opacity(0.5))
            }
            Spacer()
            Image(systemName: "chevron.right").font(.system(size: 10, weight: .bold)).foregroundStyle(.white.opacity(0.35))
        }.padding(14).background(Color.white.opacity(0.055)).clipShape(RoundedRectangle(cornerRadius: 12))
    }
    private func settingRow<Content: View>(_ title: String, detail: String, @ViewBuilder content: () -> Content) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.system(size: 12, weight: .bold))
                Text(detail).font(.system(size: 10)).foregroundStyle(.white.opacity(0.5))
            }
            Spacer()
            content()
        }.padding(14).background(Color.white.opacity(0.055)).clipShape(RoundedRectangle(cornerRadius: 12))
    }
    private func infoRow(_ title: String, _ value: String) -> some View {
        HStack { Text(title).foregroundStyle(.white.opacity(0.5)); Spacer(); Text(value).multilineTextAlignment(.trailing) }
            .font(.system(size: 11, design: .monospaced)).padding(14).background(Color.white.opacity(0.055)).clipShape(RoundedRectangle(cornerRadius: 10))
    }
    private func note(_ text: String) -> some View {
        Text(text).font(.system(size: 10)).foregroundStyle(.white.opacity(0.5)).padding(13)
            .frame(maxWidth: .infinity, alignment: .leading).background(Color.white.opacity(0.04)).clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
