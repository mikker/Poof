import XCTest

@testable import Poof

final class TextInjectorTests: XCTestCase {
  func testMultilineReplacementsUseClipboardPaste() {
    XCTAssertTrue(TextInjector.usesClipboardPaste(for: "line one\nline two"))
    XCTAssertTrue(TextInjector.usesClipboardPaste(for: "\nstarts with newline\nmore"))
    XCTAssertTrue(TextInjector.usesClipboardPaste(for: "first\rsecond"))
  }

  func testSingleLineReplacementsUseKeystrokes() {
    XCTAssertFalse(TextInjector.usesClipboardPaste(for: "plain text"))
    XCTAssertFalse(TextInjector.usesClipboardPaste(for: ""))
  }
}
