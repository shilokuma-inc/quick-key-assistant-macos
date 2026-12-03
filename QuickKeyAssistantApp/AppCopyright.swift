//
//  AppCopyright.swift
//  QuickKeyAssistantApp
//

import Foundation

/// このアプリの著作権表示（設定画面に出す）
enum AppCopyright {
    /// 著作権者と年。リポジトリの LICENSE と同じにする
    static let holder = "© 2024 Takumi Muraishi"

    /// 画面に出す 1 行。「このアプリについて」パネルの表示
    /// （pbxproj の `INFOPLIST_KEY_NSHumanReadableCopyright`）と同じにする。訳さない
    static let notice = "\(holder). All rights reserved."
}
