import Foundation
import XCTest

@testable import Poof

final class SnippetReloadHandlerTests: XCTestCase {
  func testReloadsOncePerDeliveryAfterBootstrap() throws {
    let url = try XCTUnwrap(URL(string: "poof://reload-snippets"))
    let uppercase = try XCTUnwrap(URL(string: "POOF://RELOAD-SNIPPETS"))
    var handler = SnippetReloadHandler()
    handler.open([url])

    var reloads = 0
    handler.onReload = { reloads += 1 }
    XCTAssertEqual(reloads, 0)
    handler.open([url, url])
    XCTAssertEqual(reloads, 1)
    handler.open([uppercase])
    XCTAssertEqual(reloads, 2)
  }

  func testIgnoresOtherCommandsAndArguments() throws {
    let handler = SnippetReloadHandler { XCTFail("Unexpected reload") }
    for value in [
      "https://reload-snippets", "poof://settings", "poof:reload-snippets",
      "poof:///reload-snippets", "poof://reload-snippets/", "poof://reload-snippets/file.toml",
      "poof://user:password@reload-snippets", "poof://@reload-snippets",
      "poof://reload-snippets:80", "poof://reload-snippets:",
      "poof://reload-snippets?content=test", "poof://reload-snippets?",
      "poof://reload-snippets#test", "poof://reload-snippets#", "poof://reload%2Dsnippets",
    ] {
      handler.open([try XCTUnwrap(URL(string: value), value)])
    }
  }
}
