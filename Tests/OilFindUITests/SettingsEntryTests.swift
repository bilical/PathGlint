import AppKit
import XCTest
import OilFindCore
@testable import OilFindApp

final class SettingsEntryTests: XCTestCase {
    func testResourceUsageUsesOneCoreAsOneHundredPercent() {
        XCTAssertTrue(L10n.text("settings.resourcesHint", chinese: true).contains("100% 计算"))
        XCTAssertTrue(L10n.text("settings.resourcesHint", chinese: false).contains("100% per core"))
        var usage = ResourceUsage()
        usage.sample(manager: nil, wall: 100, cpu: 50)
        XCTAssertNil(usage.cpuPercent)
        XCTAssertGreaterThan(usage.residentBytes, 0)
        usage.sample(manager: nil, wall: 300, cpu: 100)
        XCTAssertEqual(usage.cpuPercent, 25)
        usage.sample(manager: nil, wall: 400, cpu: 250)
        XCTAssertEqual(usage.cpuPercent, 150)
        XCTAssertEqual(usage.indexWritten, 0)
    }

    func testFolderPathSettingPersistsAndRefreshesSearch() throws {
        let suite = "SettingsEntryTests-\(UUID().uuidString)"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let model = SettingsModel(snapshot: true, preferences: defaults)
        XCTAssertFalse(model.includeFolderPaths)
        var changes: [Bool] = []
        model.onSearchOptionsChange = { changes.append(SettingsPreferences.searchOptions(in: defaults).includeFolderPaths) }
        model.setIncludeFolderPaths(true)
        XCTAssertTrue(model.includeFolderPaths)
        model.setIncludeFolderPaths(false)
        XCTAssertEqual(changes, [true, false])
    }

    func testSettingsHasIconAndTextAfterHintsAndInvokesTheExistingAction() throws {
        _ = NSApplication.shared
        defer { L10n.snapshotChinese = nil }
        for chinese in [true, false] {
            L10n.snapshotChinese = chinese
            let controller = SearchViewController(snapshot: true)
            controller.view.frame = NSRect(x: 0, y: 0, width: 800, height: 560)
            controller.view.layoutSubtreeIfNeeded()
            let footer = controller.footer
            footer.actionable = true; footer.needsLayout = true; footer.layoutSubtreeIfNeeded()
            let button = try XCTUnwrap(footer.subviews.compactMap { $0 as? SettingsButton }.first)
            XCTAssertEqual(button.title, chinese ? "设置" : "Settings")
            XCTAssertEqual(button.frame.maxX, footer.bounds.width - 18)
            XCTAssertTrue(controller.searchField.subviews.compactMap { $0 as? NSButton }.allSatisfy { !($0 is SettingsButton) })
            XCTAssertTrue(button.subviews.contains { $0 is NSImageView })
            let label = try XCTUnwrap(button.subviews.compactMap { $0 as? NSTextField }.first)
            XCTAssertEqual(label.stringValue, button.title)
            XCTAssertGreaterThanOrEqual(label.frame.width, ceil(label.attributedStringValue.size().width))
            for hint in footer.subviews where hint.frame.height == 18 && !hint.isHidden {
                XCTAssertLessThanOrEqual(hint.frame.maxX, button.frame.minX - 14)
            }
            var opened = 0; controller.onSettings = { opened += 1 }
            button.performClick(nil); XCTAssertEqual(opened, 1)
        }
    }
}
