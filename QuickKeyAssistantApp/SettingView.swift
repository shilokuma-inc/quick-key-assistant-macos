//
//  SettingView.swift
//  QuickKeyAssistantApp
//
//  Created by 村石 拓海 on 2024/05/23.
//

import SwiftUI

struct SettingView: View {
    @AppStorage("yourName") var yourName = "User"
    @AppStorage(ToolVisibility.storageKey) private var hiddenToolSectionIDs = ""
    
    var body: some View {
        TabView {
            VStack(spacing: 16) {
                Form {
                    TextField("YourName", text: $yourName)
                    
                    Section("Tools") {
                        ForEach(ToolSection.all) { section in
                            Toggle(section.name, isOn: isVisible(section))
                        }
                    }
                }
                
                copyrightFooter
            }
            .padding(20)
            .tabItem {
                Label("一般", systemImage: "slider.horizontal.3")
            }
        }
        .frame(width: 500, height: .none)
    }
    
    /// 著作権表示。設定のいちばん下に小さく出す
    private var copyrightFooter: some View {
        VStack(spacing: 2) {
            Text(verbatim: AppCopyright.notice)
                .accessibilityIdentifier("settings_copyright")
            Text("The contents of this app may not be copied or redistributed without permission.")
                .accessibilityIdentifier("settings_copyright_description")
        }
        .font(.footnote)
        .foregroundStyle(.secondary)
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
    }
    
    private func isVisible(_ section: ToolSection) -> Binding<Bool> {
        Binding(
            get: { !ToolVisibility.hiddenIDs(from: hiddenToolSectionIDs).contains(section.id) },
            set: { hiddenToolSectionIDs = ToolVisibility.setHidden(!$0, id: section.id, in: hiddenToolSectionIDs) }
        )
    }
}

#Preview {
    SettingView()
}
