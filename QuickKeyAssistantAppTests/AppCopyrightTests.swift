//
//  AppCopyrightTests.swift
//  QuickKeyAssistantAppTests
//

import XCTest
@testable import QuickKeyAssistantApp

final class AppCopyrightTests: XCTestCase {

    func testNoticeIsHolderFollowedByAllRightsReserved() {
        XCTAssertEqual(AppCopyright.notice, "© 2024 Takumi Muraishi. All rights reserved.")
    }

    /// 「このアプリについて」パネルの表示（Info.plist）が、設定画面の表示とずれていないこと。
    /// テストはアプリをホストにして動くので、`Bundle.main` はアプリの bundle になる
    func testAboutPanelCopyrightMatchesNotice() {
        let value = Bundle.main.object(forInfoDictionaryKey: "NSHumanReadableCopyright") as? String
        XCTAssertEqual(value, AppCopyright.notice)
    }
}
